import 'dart:convert';
import 'dart:math';

import 'package:cryptography/cryptography.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../db/daos/sync_dao.dart';

/// One change record in the shape `server/src/sync.js` stores: an opaque
/// [id], the change's [updatedAt] and [deviceId] (the server needs both for
/// last-writer-wins), and the AES-GCM [nonce] and [ciphertext] in base64.
/// Nothing else leaves the device.
class EncryptedRecord {
  const EncryptedRecord({
    required this.id,
    required this.updatedAt,
    required this.deviceId,
    required this.nonce,
    required this.ciphertext,
  });

  final String id;
  final int updatedAt;
  final String deviceId;
  final String nonce;
  final String ciphertext;

  Map<String, Object?> toJson() => {
        'id': id,
        'updatedAt': updatedAt,
        'deviceId': deviceId,
        'nonce': nonce,
        'ciphertext': ciphertext,
      };

  factory EncryptedRecord.fromJson(Map<String, dynamic> j) => EncryptedRecord(
        id: j['id'] as String,
        updatedAt: (j['updatedAt'] as num).toInt(),
        deviceId: j['deviceId'] as String,
        nonce: j['nonce'] as String,
        ciphertext: j['ciphertext'] as String,
      );
}

enum SyncKeyError {
  // A passphrase shorter than [SyncCrypto.minPassphrase].
  tooShort,
  // No sync key on this device (or it belongs to another account).
  noKey,
  // A record that doesn't decrypt with this key: the passphrase on this
  // device differs from the one that encrypted it, or it was tampered with.
  wrongKey,
}

class SyncKeyException implements Exception {
  const SyncKeyException(this.error);
  final SyncKeyError error;
  @override
  String toString() => 'SyncKeyException(${error.name})';
}

/// What Settings shows about this device's sync key.
class SyncKeyInfo {
  const SyncKeyInfo(
      {required this.accountId,
      required this.fingerprint,
      required this.persisted});

  /// The account the key was derived for (part of the salt).
  final String accountId;

  /// A short code derived from the key (`ABCD-1234`). Equal on every device
  /// that entered the same passphrase, so the user can compare them.
  final String fingerprint;

  /// False when the secure store couldn't save it (web without a secure
  /// context, Linux without a keyring): the key then lasts until the app
  /// closes and has to be entered again.
  final bool persisted;
}

class _Keys {
  _Keys(this.info, this.enc, this.id);
  final SyncKeyInfo info;
  final SecretKey enc;
  final SecretKey id;
}

/// Runs PBKDF2 off the UI thread on native platforms (`compute` runs it
/// inline on web, where WebCrypto does the work).
Future<List<int>> _deriveMaster(List<String> args) async {
  final pbkdf2 = Pbkdf2(
    macAlgorithm: Hmac.sha256(),
    iterations: SyncCrypto.kdfIterations,
    bits: 256,
  );
  final key = await pbkdf2.deriveKey(
    secretKey: SecretKey(utf8.encode(args[0])),
    nonce: utf8.encode('${SyncCrypto._saltPrefix}${args[1]}'),
  );
  return key.extractBytes();
}

/// End-to-end encryption for sync. The key is derived on the device from
/// the user's passphrase or recovery code with PBKDF2-HMAC-SHA256
/// ([kdfIterations] rounds, salted with the account id), kept only in the
/// OS secure store (`flutter_secure_storage`), and never sent anywhere:
/// the server only gets [EncryptedRecord]s.
///
/// From the 32-byte master key, HKDF-SHA256 derives an AES-256-GCM key for
/// the records and an HMAC key for their ids. Each [SyncChange] is
/// encrypted as JSON with a fresh 12-byte nonce; the record's id,
/// `updatedAt` and `deviceId` are the associated data, so the server can't
/// move a blob to another id or change its time without decryption
/// failing. The id is `HMAC(table:uid)` (32 hex), so the server can't see
/// which table a record belongs to.
class SyncCrypto {
  SyncCrypto._();
  static final instance = SyncCrypto._();

  static const minPassphrase = 12;
  static const kdfIterations = 600000;
  static const _saltPrefix = 'duastella-sync-v1:';
  static const _storageKey = 'sync_key_v1';
  // Crockford base32: no I, L, O or U, so a written-down code reads back.
  static const _alphabet = '0123456789ABCDEFGHJKMNPQRSTVWXYZ';
  static const _codeLength = 28; // 140 bits
  static const _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
  );
  static final _aes = AesGcm.with256bits();
  static final _hmac = Hmac.sha256();

  /// This device's key for the signed-in account; null when there is none.
  final ValueNotifier<SyncKeyInfo?> key = ValueNotifier(null);

  _Keys? _keys;
  String? _loadedFor;

  bool get hasKey => _keys != null;

  /// A new random recovery code for the first device: 28 Crockford base32
  /// characters (140 bits) in groups of four.
  static String newRecoveryCode() {
    final rnd = Random.secure();
    final chars = List.generate(
        _codeLength, (_) => _alphabet[rnd.nextInt(_alphabet.length)]);
    final groups = <String>[];
    for (var i = 0; i < chars.length; i += 4) {
      groups.add(chars.sublist(i, i + 4).join());
    }
    return groups.join('-');
  }

  /// What the key is derived from. Something shaped like a recovery code
  /// (28 base32 characters, any case, spaces or dashes) becomes its
  /// canonical form, so it can be typed back loosely; anything else is a
  /// passphrase, trimmed and otherwise exact.
  static String normalize(String input) {
    final trimmed = input.trim();
    final compact = trimmed
        .toUpperCase()
        .replaceAll(RegExp(r'[\s-]'), '')
        .replaceAll('O', '0')
        .replaceAll(RegExp('[IL]'), '1');
    if (compact.length == _codeLength &&
        compact.split('').every(_alphabet.contains)) {
      return compact;
    }
    return trimmed;
  }

  /// Loads the stored key for [accountId] (null: signed out). A key saved
  /// for another account is ignored, not deleted.
  Future<void> load(String? accountId) async {
    if (accountId == null) {
      _set(null);
      _loadedFor = null;
      return;
    }
    if (_loadedFor == accountId && _keys != null) return;
    _loadedFor = accountId;
    try {
      final raw = await _storage.read(key: _storageKey);
      final j = raw == null ? null : jsonDecode(raw) as Map<String, dynamic>;
      if (j == null || j['account'] != accountId) {
        _set(null);
        return;
      }
      _set(await _keysFor(accountId, base64Decode(j['key'] as String),
          persisted: true));
    } catch (e) {
      debugPrint('SyncCrypto.load failed: $e');
      // Keep a key entered this session if the store can't be read.
      if (_keys?.info.accountId != accountId) _set(null);
    }
  }

  /// Derives the key from [passphrase] (a recovery code or the user's own
  /// passphrase, see [normalize]) for [accountId] and saves it in the
  /// secure store. The same passphrase gives the same key on every device
  /// of the account. Takes a moment: PBKDF2 is meant to be slow.
  Future<SyncKeyInfo> setPassphrase(String accountId, String passphrase) async {
    final secret = normalize(passphrase);
    if (secret.length < minPassphrase) {
      throw const SyncKeyException(SyncKeyError.tooShort);
    }
    final master = await compute(_deriveMaster, [secret, accountId]);
    var persisted = true;
    try {
      await _storage.write(
          key: _storageKey,
          value: jsonEncode({
            'v': 1,
            'account': accountId,
            'key': base64Encode(master),
          }));
    } catch (e) {
      debugPrint('SyncCrypto: secure store unavailable, key kept in memory: $e');
      persisted = false;
    }
    final keys = await _keysFor(accountId, master, persisted: persisted);
    _loadedFor = accountId;
    _set(keys);
    return keys.info;
  }

  /// Deletes the key from this device. Synced data on the server stays
  /// encrypted; entering the passphrase again brings sync back.
  Future<void> forget() async {
    try {
      await _storage.delete(key: _storageKey);
    } catch (e) {
      debugPrint('SyncCrypto.forget failed: $e');
    }
    _set(null);
  }

  /// The opaque id [change] is stored under on the server.
  Future<String> recordId(SyncChange change) async =>
      _recordId(_require(), change.recordId);

  /// Encrypts [change] for upload.
  Future<EncryptedRecord> encrypt(SyncChange change) async {
    final keys = _require();
    final id = await _recordId(keys, change.recordId);
    final box = await _aes.encrypt(
      utf8.encode(jsonEncode(change.toJson())),
      secretKey: keys.enc,
      nonce: _aes.newNonce(),
      aad: _aad(id, change.updatedAt, change.deviceId),
    );
    return EncryptedRecord(
      id: id,
      updatedAt: change.updatedAt,
      deviceId: change.deviceId,
      nonce: base64Encode(box.nonce),
      ciphertext: base64Encode([...box.cipherText, ...box.mac.bytes]),
    );
  }

  /// Decrypts a pulled [record] back into the change it carries. Throws
  /// [SyncKeyException] with [SyncKeyError.wrongKey] if it doesn't
  /// authenticate with this key or doesn't match its own id and times.
  Future<SyncChange> decrypt(EncryptedRecord record) async {
    final keys = _require();
    final SyncChange change;
    try {
      final data = base64Decode(record.ciphertext);
      const macLength = 16; // AES-GCM tag
      if (data.length < macLength) {
        throw const SyncKeyException(SyncKeyError.wrongKey);
      }
      final clear = await _aes.decrypt(
        SecretBox(
          data.sublist(0, data.length - macLength),
          nonce: base64Decode(record.nonce),
          mac: Mac(data.sublist(data.length - macLength)),
        ),
        secretKey: keys.enc,
        aad: _aad(record.id, record.updatedAt, record.deviceId),
      );
      change = SyncChange.fromJson(
          jsonDecode(utf8.decode(clear)) as Map<String, dynamic>);
    } on SyncKeyException {
      rethrow;
    } catch (e) {
      // SecretBoxAuthenticationError, bad base64 or JSON.
      throw const SyncKeyException(SyncKeyError.wrongKey);
    }
    if (change.updatedAt != record.updatedAt ||
        change.deviceId != record.deviceId ||
        await _recordId(keys, change.recordId) != record.id) {
      throw const SyncKeyException(SyncKeyError.wrongKey);
    }
    return change;
  }

  _Keys _require() {
    final keys = _keys;
    if (keys == null) throw const SyncKeyException(SyncKeyError.noKey);
    return keys;
  }

  void _set(_Keys? keys) {
    _keys = keys;
    key.value = keys?.info;
  }

  static List<int> _aad(String id, int updatedAt, String deviceId) =>
      utf8.encode('$id|$updatedAt|$deviceId');

  static Future<String> _recordId(_Keys keys, String plainId) async {
    final mac =
        await _hmac.calculateMac(utf8.encode(plainId), secretKey: keys.id);
    return _hex(mac.bytes.sublist(0, 16));
  }

  static Future<_Keys> _keysFor(String accountId, List<int> master,
      {required bool persisted}) async {
    final hkdf = Hkdf(hmac: Hmac.sha256(), outputLength: 32);
    final masterKey = SecretKey(master);
    final salt = utf8.encode('$_saltPrefix$accountId');
    Future<SecretKey> sub(String info) => hkdf.deriveKey(
        secretKey: masterKey, nonce: salt, info: utf8.encode(info));
    final enc = await sub('records');
    final id = await sub('record-ids');
    final fp = _hex((await (await sub('fingerprint')).extractBytes())
            .sublist(0, 4))
        .toUpperCase();
    return _Keys(
      SyncKeyInfo(
        accountId: accountId,
        fingerprint: '${fp.substring(0, 4)}-${fp.substring(4)}',
        persisted: persisted,
      ),
      enc,
      id,
    );
  }

  static String _hex(List<int> bytes) =>
      bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
}
