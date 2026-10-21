import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'billing_service.dart';
import 'server_status.dart';

/// The signed-in account.
class Account {
  final String id;
  final String email;
  const Account({required this.id, required this.email});
}

/// Why a sign-in step failed, for the message the screen shows.
enum AuthError {
  invalidEmail,
  invalidCode,
  // Asked for a new code less than a minute after the last one.
  tooSoon,
  // Too many codes or wrong guesses: wait, or ask for a new code.
  tooMany,
  // The server can't send email (not configured).
  unavailable,
  network,
  server,
  // The user closed the Google sign-in sheet: nothing to report.
  canceled,
  wrongPassword,
  // Creating an account with a password shorter than [AuthService.minPassword].
  passwordTooShort,
  // Creating an account for an email that already has one.
  accountExists,
}

class AuthException implements Exception {
  final AuthError error;
  final String message;
  const AuthException(this.error, this.message);
  @override
  String toString() => 'AuthException($error): $message';
}

/// Optional sign-in with the server (`server/src/auth.js`): with email and
/// password ([signInWithPassword]), with Google ([signInWithGoogle]) or by
/// emailed 6-digit code ([requestCode], then [verify]). Each way the first sign-in creates the
/// account, and the server answers a session token, kept in
/// `shared_preferences`. Premium and event
/// suggestions need it, so a purchase follows the person to any device;
/// everything else works signed out.
///
/// [account] is null while signed out, so any widget can listen to it.
class AuthService {
  static const _tokenKey = 'auth_token';
  static const _idKey = 'auth_account_id';
  static const _emailKey = 'auth_email';

  static final AuthService instance = AuthService();

  final http.Client _client;
  final BillingService? _billingOverride;
  AuthService({http.Client? client, BillingService? billing})
      : _client = client ?? http.Client(),
        _billingOverride = billing;

  // Not a field: BillingService.instance also reaches for this class.
  BillingService get _billing => _billingOverride ?? BillingService.instance;

  final ValueNotifier<Account?> account = ValueNotifier(null);

  String? _token;
  bool _loaded = false;

  /// Reads the saved session (no network). Safe to call repeatedly.
  Future<void> load() async {
    if (_loaded) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      _token = prefs.getString(_tokenKey);
      final id = prefs.getString(_idKey);
      final email = prefs.getString(_emailKey);
      account.value = _token != null && id != null && email != null
          ? Account(id: id, email: email)
          : null;
    } catch (e) {
      debugPrint('AuthService.load failed: $e'); // stays signed out
    }
    _loaded = true;
  }

  /// The session token, or null while signed out.
  Future<String?> token() async {
    await load();
    return account.value == null ? null : _token;
  }

  /// Emails a sign-in code to [email]. [language] is the app's language
  /// code, for the email's text.
  Future<void> requestCode(String email, {String? language}) async {
    final res = await _post('/api/auth/code', {
      'email': email.trim(),
      if (language != null) 'language': language,
    });
    if (res.statusCode == 204 || res.statusCode == 200) return;
    throw switch (res.statusCode) {
      400 => AuthException(AuthError.invalidEmail, _errorFrom(res)),
      429 => AuthException(
          _errorFrom(res).startsWith('Wait')
              ? AuthError.tooSoon
              : AuthError.tooMany,
          _errorFrom(res)),
      503 => AuthException(AuthError.unavailable, _errorFrom(res)),
      _ => AuthException(AuthError.server, _errorFrom(res)),
    };
  }

  /// Checks [code] for [email] and saves the session. Premium bought on this
  /// install before signing in moves to the account (the install id is
  /// sent along).
  Future<Account> verify(String email, String code) async {
    final res = await _post('/api/auth/verify', {
      'email': email.trim(),
      'code': code.trim(),
      'installId': await _billing.getUserId(),
    });
    if (res.statusCode != 200) {
      throw switch (res.statusCode) {
        400 => AuthException(AuthError.invalidCode, _errorFrom(res)),
        429 => AuthException(AuthError.tooMany, _errorFrom(res)),
        _ => AuthException(AuthError.server, _errorFrom(res)),
      };
    }
    return _saveSession(res);
  }

  /// Shortest password the server accepts (`MIN_PASSWORD` in auth.js).
  static const minPassword = 8;

  /// Signs in with [email] and [password], or with [create] makes a new
  /// account with them first. Needs no email from the server. As with
  /// [verify], Premium bought on this install moves to the account.
  Future<Account> signInWithPassword(String email, String password,
      {bool create = false}) async {
    final res = await _post(create ? '/api/auth/register' : '/api/auth/login', {
      'email': email.trim(),
      'password': password,
      'installId': await _billing.getUserId(),
    });
    if (res.statusCode != 200 && res.statusCode != 201) {
      final message = _errorFrom(res);
      throw switch (res.statusCode) {
        400 => AuthException(
            message.startsWith('Password')
                ? AuthError.passwordTooShort
                : AuthError.invalidEmail,
            message),
        401 => AuthException(AuthError.wrongPassword, message),
        409 => AuthException(AuthError.accountExists, message),
        429 => AuthException(AuthError.tooMany, message),
        _ => AuthException(AuthError.server, message),
      };
    }
    return _saveSession(res);
  }

  /// Google's OAuth clients, set at build time
  /// (`--dart-define=GOOGLE_SERVER_CLIENT_ID=…`, the *Web* client the server
  /// also accepts; on iOS also `GOOGLE_IOS_CLIENT_ID`). The default is the
  /// production Web client (not a secret). Empty hides the Google button.
  static const googleServerClientId = String.fromEnvironment(
    'GOOGLE_SERVER_CLIENT_ID',
    defaultValue:
        '1061641443870-2mvi9cdcq20tb6ak09jsn0oqbgtb8mmr.apps.googleusercontent.com',
  );
  static const googleIosClientId =
      String.fromEnvironment('GOOGLE_IOS_CLIENT_ID');

  bool _googleReady = false;

  /// Sign in (or create the account) with the Google account on the phone:
  /// Google hands us an ID token, the server checks it and answers a
  /// session, as [verify] does.
  Future<Account> signInWithGoogle() async {
    if (googleServerClientId.isEmpty) {
      throw const AuthException(AuthError.unavailable, 'Google not configured');
    }
    final google = GoogleSignIn.instance;
    final String? idToken;
    try {
      if (!_googleReady) {
        await google.initialize(
          clientId: googleIosClientId.isEmpty ? null : googleIosClientId,
          serverClientId: googleServerClientId,
        );
        _googleReady = true;
      }
      final user = await google.authenticate(scopeHint: const ['email']);
      idToken = user.authentication.idToken;
    } on GoogleSignInException catch (e) {
      throw AuthException(
          e.code == GoogleSignInExceptionCode.canceled
              ? AuthError.canceled
              : AuthError.server,
          '$e');
    }
    if (idToken == null) {
      throw const AuthException(AuthError.server, 'Google gave no ID token');
    }
    final res = await _post('/api/auth/google', {
      'idToken': idToken,
      'installId': await _billing.getUserId(),
    });
    if (res.statusCode != 200) {
      throw AuthException(
          res.statusCode == 503 ? AuthError.unavailable : AuthError.server,
          _errorFrom(res));
    }
    return _saveSession(res);
  }

  Future<Account> _saveSession(http.Response res) async {
    final Account signedIn;
    final String token;
    try {
      final json = jsonDecode(res.body) as Map<String, dynamic>;
      final acc = json['account'] as Map<String, dynamic>;
      token = json['token'] as String;
      signedIn =
          Account(id: acc['id'] as String, email: acc['email'] as String);
    } catch (e) {
      throw AuthException(AuthError.server, 'Bad response: $e');
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, token);
    await prefs.setString(_idKey, signedIn.id);
    await prefs.setString(_emailKey, signedIn.email);
    _token = token;
    _loaded = true;
    account.value = signedIn;
    try {
      await _billing.refreshStatus();
    } catch (e) {
      debugPrint('AuthService.verify: premium refresh failed: $e');
    }
    return signedIn;
  }

  /// Ends the session on the server (best effort) and here. Premium stays
  /// with the account; this device just stops using it.
  Future<void> signOut() async {
    final headers = await authHeaders();
    if (headers.isNotEmpty) {
      try {
        final base = await _billing.getBaseUrl();
        await ServerStatus.instance.track(_client
            .post(Uri.parse('$base/api/auth/logout'), headers: headers)
            .timeout(const Duration(seconds: 10)));
      } catch (e) {
        debugPrint('AuthService.signOut: server logout failed: $e');
      }
    }
    if (_googleReady) {
      try {
        await GoogleSignIn.instance.signOut();
      } catch (e) {
        debugPrint('AuthService.signOut: Google sign-out failed: $e');
      }
    }
    await clearLocal();
  }

  /// Deletes the account and everything the server keeps for it (a running
  /// subscription is cancelled), then signs out here.
  Future<void> deleteAccount() async {
    final headers = await authHeaders();
    if (headers.isEmpty) return;
    final base = await _billing.getBaseUrl();
    final http.Response res;
    try {
      res = await ServerStatus.instance.track(_client
          .delete(Uri.parse('$base/api/auth/account'), headers: headers)
          .timeout(const Duration(seconds: 30)));
    } catch (e) {
      throw AuthException(AuthError.network, '$e');
    }
    if (res.statusCode != 204 &&
        res.statusCode != 200 &&
        res.statusCode != 401) {
      throw AuthException(AuthError.server, _errorFrom(res));
    }
    await clearLocal();
  }

  /// Forgets the session on this device only (also used when the server
  /// says it expired).
  Future<void> clearLocal() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
    await prefs.remove(_idKey);
    await prefs.remove(_emailKey);
    _token = null;
    _loaded = true;
    account.value = null;
    await _billing.clearPremium();
  }

  /// `Authorization: Bearer …` while signed in, else empty.
  Future<Map<String, String>> authHeaders() async {
    final t = await token();
    return t == null ? const {} : {'Authorization': 'Bearer $t'};
  }

  Future<http.Response> _post(String path, Map<String, dynamic> body) async {
    final base = await _billing.getBaseUrl();
    try {
      return await ServerStatus.instance.track(_client
          .post(
            Uri.parse('$base$path'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode(body),
          )
          .timeout(const Duration(seconds: 20)));
    } catch (e) {
      throw AuthException(AuthError.network, '$e');
    }
  }

  static String _errorFrom(http.Response res) {
    try {
      final body = jsonDecode(res.body);
      if (body is Map && body['error'] is String) {
        return body['error'] as String;
      }
    } catch (_) {}
    return 'HTTP ${res.statusCode}';
  }
}
