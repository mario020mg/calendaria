import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../db/change_tracker.dart';
import '../db/repository.dart';
import 'auth_service.dart';
import 'billing_service.dart';
import 'server_status.dart';
import 'sync_crypto.dart';

/// Why the last sync didn't go through (or what it's waiting for).
enum SyncProblem {
  // Nobody is signed in.
  signedOut,
  // No sync key on this device yet (Settings' "Sync encryption" card).
  noKey,
  // The server couldn't be reached; local changes stay queued.
  offline,
  // Records from another device didn't decrypt with this key.
  wrongKey,
  // The account's sync storage on the server is full (413).
  storageFull,
  // Any other server answer.
  server,
}

/// What Settings' "Sync" card shows.
@immutable
class SyncStatus {
  const SyncStatus({
    this.enabled = false,
    this.syncing = false,
    this.lastSync,
    this.pending = 0,
    this.undecryptable = 0,
    this.problem,
  });

  /// The user's on/off switch.
  final bool enabled;
  final bool syncing;

  /// When this device last finished a sync with the server, or null.
  final DateTime? lastSync;

  /// Local changes not sent yet.
  final int pending;

  /// Records pulled with this key that couldn't be decrypted (see
  /// [SyncProblem.wrongKey]).
  final int undecryptable;
  final SyncProblem? problem;

  SyncStatus copyWith({
    bool? enabled,
    bool? syncing,
    DateTime? lastSync,
    int? pending,
    int? undecryptable,
    SyncProblem? problem,
    bool clearProblem = false,
  }) =>
      SyncStatus(
        enabled: enabled ?? this.enabled,
        syncing: syncing ?? this.syncing,
        lastSync: lastSync ?? this.lastSync,
        pending: pending ?? this.pending,
        undecryptable: undecryptable ?? this.undecryptable,
        problem: clearProblem ? null : (problem ?? this.problem),
      );
}

class _SyncHttpException implements Exception {
  const _SyncHttpException(this.statusCode);
  final int statusCode;
  @override
  String toString() => '_SyncHttpException($statusCode)';
}

/// Multi-device sync: local changes are encrypted ([SyncCrypto]) and pushed
/// to `POST /api/sync/push`; other devices' records come from
/// `GET /api/sync/pull`, are decrypted and merged with
/// `Repository.applyRemoteChanges` (last writer wins).
///
/// It only runs while someone is signed in, this device has the sync key
/// and the user turned sync on ([setEnabled], off by default). Then it runs
/// at start ([start], from `main.dart`), a few seconds after every DAO save
/// (`Repository.localWrites`), when the server is reachable again
/// (`ServerStatus.offline` turning false), when the app comes back to the
/// foreground, when the account or key changes, and on "Sync now".
///
/// Nothing is lost offline: what to push is read from the database each
/// time, everything after the push cursor (the `updatedAt` of the last
/// change the server accepted), so changes made offline are sent on the
/// next run. A failed run retries by itself with a growing delay.
///
/// The cursors live in `shared_preferences` per account and key
/// fingerprint, so a new key (or another account) uploads this device's
/// data again and re-reads the server from the start.
class SyncService with WidgetsBindingObserver {
  SyncService._();
  static final SyncService instance = SyncService._();

  static const _enabledKey = 'sync_enabled';
  static const _pushPrefix = 'sync_push_cursor_';
  static const _pullPrefix = 'sync_pull_cursor_';
  static const _lastPrefix = 'sync_last_at_';
  static const _badPrefix = 'sync_undecryptable_';

  // Below the server's 500 records / 4 MB per push.
  static const _pushBatch = 200;
  static const _pullPage = 500;
  static const _debounce = Duration(seconds: 3);
  static const _maxRetry = Duration(minutes: 15);

  final http.Client _client = http.Client();
  final AuthService _auth = AuthService.instance;
  final SyncCrypto _crypto = SyncCrypto.instance;
  final Repository _repo = Repository.instance;

  final ValueNotifier<SyncStatus> status = ValueNotifier(const SyncStatus());

  bool _started = false;
  Future<void>? _running;
  bool _again = false;
  Timer? _debounceTimer;
  Timer? _retryTimer;
  Duration _retryDelay = const Duration(minutes: 1);
  String? _scope;

  /// Loads the switch and the stored key, starts listening for writes,
  /// account/key changes and connectivity, and syncs once. Call after
  /// `AuthService.load()`. Safe to call again.
  Future<void> start() async {
    if (_started) return;
    _started = true;
    try {
      final prefs = await SharedPreferences.getInstance();
      _set(status.value.copyWith(enabled: prefs.getBool(_enabledKey) ?? false));
    } catch (e) {
      debugPrint('SyncService.start: prefs failed: $e');
    }
    _repo.localWrites.listen((_) => _schedule());
    _auth.account.addListener(_onAccount);
    _crypto.key.addListener(_onKey);
    ServerStatus.instance.offline.addListener(_onConnectivity);
    WidgetsBinding.instance.addObserver(this);
    await _onAccount();
  }

  /// Turns sync on or off for this device (Settings' switch). Turning it on
  /// syncs right away.
  Future<void> setEnabled(bool on) async {
    _set(status.value.copyWith(enabled: on, clearProblem: true));
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_enabledKey, on);
    } catch (e) {
      debugPrint('SyncService.setEnabled: prefs failed: $e');
    }
    if (on) {
      await syncNow();
    } else {
      _debounceTimer?.cancel();
      _retryTimer?.cancel();
    }
  }

  /// Runs a sync now (Settings' "Sync now"), or right after the one in
  /// progress. Never throws: the outcome is in [status].
  Future<void> syncNow() {
    _debounceTimer?.cancel();
    if (_running != null) {
      _again = true;
      return _running!;
    }
    return _running = _loop().whenComplete(() => _running = null);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _schedule(Duration.zero);
  }

  Future<void> _onAccount() async {
    final account = _auth.account.value;
    await _crypto.load(account?.id);
    await _onKey();
  }

  Future<void> _onKey() async {
    await _loadScope();
    if (_scope != null) _schedule(Duration.zero);
  }

  void _onConnectivity() {
    if (!ServerStatus.instance.offline.value &&
        !status.value.syncing &&
        status.value.problem == SyncProblem.offline) {
      _schedule(Duration.zero);
    }
  }

  void _schedule([Duration delay = _debounce]) {
    if (!status.value.enabled) return;
    _debounceTimer?.cancel();
    _debounceTimer = Timer(delay, syncNow);
  }

  /// The cursors' prefs suffix for the signed-in account and current key,
  /// or null when sync can't run; refreshes [status] from prefs.
  Future<void> _loadScope() async {
    final account = _auth.account.value;
    final key = _crypto.key.value;
    if (account == null) {
      _scope = null;
      _set(status.value.copyWith(problem: SyncProblem.signedOut));
      return;
    }
    if (key == null || key.accountId != account.id) {
      _scope = null;
      _set(status.value.copyWith(problem: SyncProblem.noKey));
      return;
    }
    final scope = '${account.id}_${key.fingerprint}';
    if (scope == _scope) return;
    _scope = scope;
    try {
      final prefs = await SharedPreferences.getInstance();
      final last = prefs.getInt('$_lastPrefix$scope');
      final bad = prefs.getInt('$_badPrefix$scope') ?? 0;
      _set(SyncStatus(
        enabled: status.value.enabled,
        lastSync:
            last == null ? null : DateTime.fromMillisecondsSinceEpoch(last),
        pending: await _pendingCount(prefs, scope),
        undecryptable: bad,
        problem: bad > 0 ? SyncProblem.wrongKey : null,
      ));
    } catch (e) {
      debugPrint('SyncService: loading sync state failed: $e');
    }
  }

  Future<void> _loop() async {
    do {
      _again = false;
      await _run();
    } while (_again && status.value.enabled);
  }

  Future<void> _run() async {
    if (!status.value.enabled) return;
    await _auth.load();
    await _crypto.load(_auth.account.value?.id);
    await _loadScope();
    final scope = _scope;
    if (scope == null) return;
    _retryTimer?.cancel();
    // The widget's background engine may have written since: stamp from
    // the database's newest time (see ChangeTracker.invalidate).
    ChangeTracker.instance.invalidate();
    _set(status.value.copyWith(syncing: true));
    try {
      final prefs = await SharedPreferences.getInstance();
      final bad = await _pull(prefs, scope);
      await _push(prefs, scope);
      if (_scope != scope) return; // account or key changed meanwhile
      final now = DateTime.now();
      await prefs.setInt('$_lastPrefix$scope', now.millisecondsSinceEpoch);
      _retryDelay = const Duration(minutes: 1);
      _set(SyncStatus(
        enabled: status.value.enabled,
        lastSync: now,
        pending: await _pendingCount(prefs, scope),
        undecryptable: bad,
        problem: bad > 0 ? SyncProblem.wrongKey : null,
      ));
    } on _SyncHttpException catch (e) {
      debugPrint('SyncService: server answered ${e.statusCode}');
      if (e.statusCode == 401) {
        await _auth.clearLocal(); // the session expired
        _set(status.value.copyWith(problem: SyncProblem.signedOut));
      } else if (e.statusCode == 413) {
        _set(status.value.copyWith(problem: SyncProblem.storageFull));
      } else {
        _set(status.value.copyWith(problem: SyncProblem.server));
        _retryLater();
      }
    } on SyncKeyException {
      _set(status.value.copyWith(problem: SyncProblem.noKey));
    } catch (e) {
      // No network, DNS, TLS or timeout: the changes stay queued.
      debugPrint('SyncService: sync failed: $e');
      _set(status.value.copyWith(problem: SyncProblem.offline));
      _retryLater();
    } finally {
      _set(status.value.copyWith(syncing: false));
      await _refreshPending(scope);
    }
  }

  /// Pulls every page after the pull cursor and merges it. Records from
  /// this device are skipped (they're already here); records that don't
  /// decrypt are counted and skipped, so one device with another key
  /// doesn't stop sync. Returns the undecryptable count for this key.
  Future<int> _pull(SharedPreferences prefs, String scope) async {
    final deviceId = await ChangeTracker.instance.deviceId();
    var cursor = prefs.getInt('$_pullPrefix$scope') ?? 0;
    var bad = prefs.getInt('$_badPrefix$scope') ?? 0;
    while (true) {
      final body = await _request((base, headers) => _client.get(
          Uri.parse('$base/api/sync/pull?since=$cursor&limit=$_pullPage'),
          headers: headers));
      final records = (body['records'] as List? ?? const [])
          .map((r) => EncryptedRecord.fromJson(r as Map<String, dynamic>));
      final changes = <SyncChange>[];
      for (final r in records) {
        if (r.deviceId == deviceId) continue;
        try {
          changes.add(await _crypto.decrypt(r));
        } on SyncKeyException catch (e) {
          if (e.error != SyncKeyError.wrongKey) rethrow;
          bad++;
        }
      }
      if (changes.isNotEmpty) await _repo.applyRemoteChanges(changes);
      cursor = (body['cursor'] as num?)?.toInt() ?? cursor;
      await prefs.setInt('$_pullPrefix$scope', cursor);
      await prefs.setInt('$_badPrefix$scope', bad);
      if (body['more'] != true) return bad;
    }
  }

  /// Pushes this device's changes after the push cursor in batches, moving
  /// the cursor after each accepted batch. A batch never splits changes
  /// with the same `updatedAt` (one save can stamp several rows alike),
  /// since the cursor is exclusive.
  Future<void> _push(SharedPreferences prefs, String scope) async {
    final cursor = prefs.getInt('$_pushPrefix$scope') ?? 0;
    final changes = await _repo.changesSince(cursor, localOnly: true);
    var i = 0;
    while (i < changes.length) {
      var end =
          i + _pushBatch < changes.length ? i + _pushBatch : changes.length;
      while (end < changes.length &&
          changes[end].updatedAt == changes[end - 1].updatedAt) {
        end++;
      }
      final batch = changes.sublist(i, end);
      final records = [
        for (final c in batch) (await _crypto.encrypt(c)).toJson(),
      ];
      await _request((base, headers) => _client.post(
            Uri.parse('$base/api/sync/push'),
            headers: {...headers, 'Content-Type': 'application/json'},
            body: jsonEncode({'records': records}),
          ));
      await prefs.setInt('$_pushPrefix$scope', batch.last.updatedAt);
      i = end;
    }
  }

  /// One authenticated call to our server; the decoded JSON on 200.
  Future<Map<String, dynamic>> _request(
      Future<http.Response> Function(String base, Map<String, String> headers)
          send) async {
    final headers = await _auth.authHeaders();
    if (headers.isEmpty) throw const _SyncHttpException(401);
    final base = await BillingService.instance.getBaseUrl();
    final res = await ServerStatus.instance
        .track(send(base, headers).timeout(const Duration(seconds: 30)));
    if (res.statusCode != 200) throw _SyncHttpException(res.statusCode);
    return jsonDecode(res.body) as Map<String, dynamic>;
  }

  Future<int> _pendingCount(SharedPreferences prefs, String scope) async {
    final cursor = prefs.getInt('$_pushPrefix$scope') ?? 0;
    return (await _repo.changesSince(cursor, localOnly: true)).length;
  }

  Future<void> _refreshPending(String scope) async {
    if (_scope != scope) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      _set(status.value.copyWith(pending: await _pendingCount(prefs, scope)));
    } catch (e) {
      debugPrint('SyncService: counting pending changes failed: $e');
    }
  }

  void _retryLater() {
    _retryTimer?.cancel();
    _retryTimer = Timer(_retryDelay, syncNow);
    final next = _retryDelay * 2;
    _retryDelay = next > _maxRetry ? _maxRetry : next;
  }

  void _set(SyncStatus s) => status.value = s;
}
