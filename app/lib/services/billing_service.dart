import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

import 'auth_service.dart';
import 'play_billing.dart';
import 'server_status.dart';

/// What `GET /api/subscription/:userId` reports for this install.
class SubscriptionStatus {
  final bool premium;
  final String? plan;
  final String? status;

  /// Where Premium was bought: `google` (Google Play) or `stripe` (website).
  final String? store;
  final DateTime? currentPeriodEnd;
  const SubscriptionStatus({
    required this.premium,
    this.plan,
    this.status,
    this.store,
    this.currentPeriodEnd,
  });

  factory SubscriptionStatus.fromJson(Map<String, dynamic> json) {
    final end = json['currentPeriodEnd'];
    DateTime? periodEnd;
    if (end is num) {
      // The server stores Stripe timestamps (seconds); accept ms too.
      final v = end.toInt();
      periodEnd =
          DateTime.fromMillisecondsSinceEpoch(v < 100000000000 ? v * 1000 : v);
    } else if (end is String) {
      periodEnd = DateTime.tryParse(end);
    }
    return SubscriptionStatus(
      premium: json['premium'] == true,
      plan: json['plan'] as String?,
      status: json['status'] as String?,
      store: json['store'] as String?,
      currentPeriodEnd: periodEnd,
    );
  }
}

/// Talks to the Calendaria Duastella server (`server/`) to sell Premium. On
/// Android the purchase goes through Google Play ([PlayBilling]) and its
/// token is checked by the server ([verifyGooglePurchase]); elsewhere it
/// starts a Stripe Checkout with `POST /api/checkout` and opens its URL in
/// the browser. The status is read from `GET /api/auth/me`. Premium belongs to the
/// signed-in account ([AuthService]): buying needs a session, and signed
/// out there is no Premium. The anonymous install ID ([getUserId]) is only
/// sent when signing in, so a purchase made before accounts existed moves
/// to the account.
///
/// The last known premium flag is cached in `shared_preferences` and
/// exposed through [premium] so any widget can listen to it.
class BillingService {
  /// Server base URL, overridable at build time with
  /// `--dart-define=CALENDARIA_SERVER_URL=https://…` and at runtime with
  /// [setBaseUrl]. The default is the production server; a local `npm start`
  /// is `http://10.0.2.2:3000` from the Android emulator.
  static const defaultBaseUrl = String.fromEnvironment(
    'CALENDARIA_SERVER_URL',
    defaultValue: 'https://duastella.com',
  );

  static const _baseUrlKey = 'billing_base_url';
  static const _userIdKey = 'billing_user_id';
  static const _premiumKey = 'billing_premium';
  static const _planKey = 'billing_plan';
  static const _storeKey = 'billing_store';

  /// Native side: `MainActivity.kt` / `AppDelegate.swift`.
  static const _browserChannel = MethodChannel('calendaria/browser');

  static final BillingService instance = BillingService();

  final http.Client _client;
  final AuthService? _authOverride;
  BillingService({http.Client? client, AuthService? auth})
      : _client = client ?? http.Client(),
        _authOverride = auth;

  // Not a field: AuthService.instance also reaches for this class.
  AuthService get _auth => _authOverride ?? AuthService.instance;

  /// Last known premium flag; `true` once the server confirms a purchase.
  final ValueNotifier<bool> premium = ValueNotifier(false);

  /// Plan id (`monthly`, `yearly`, or a legacy `lifetime`) of the active purchase.
  String? plan;

  /// Where the active purchase was made (see [SubscriptionStatus.store]).
  String? store;

  bool _loaded = false;

  /// Reads the cached premium flag (no network). Safe to call repeatedly.
  Future<void> load() async {
    if (_loaded) return;
    final prefs = await SharedPreferences.getInstance();
    premium.value = prefs.getBool(_premiumKey) ?? false;
    plan = prefs.getString(_planKey);
    store = prefs.getString(_storeKey);
    _loaded = true;
  }

  Future<String> getBaseUrl() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_baseUrlKey);
    final url =
        (saved == null || saved.trim().isEmpty) ? defaultBaseUrl : saved;
    return url.trim().replaceAll(RegExp(r'/+$'), '');
  }

  Future<void> setBaseUrl(String? url) async {
    final prefs = await SharedPreferences.getInstance();
    if (url == null || url.trim().isEmpty) {
      await prefs.remove(_baseUrlKey);
    } else {
      await prefs.setString(_baseUrlKey, url.trim());
    }
  }

  /// Stable anonymous install ID, created on first use.
  Future<String> getUserId() async {
    final prefs = await SharedPreferences.getInstance();
    var id = prefs.getString(_userIdKey);
    if (id == null || id.isEmpty) {
      id = const Uuid().v4();
      await prefs.setString(_userIdKey, id);
    }
    return id;
  }

  /// The signed-in account's `Authorization` header, or empty.
  Future<Map<String, String>> authHeaders() => _auth.authHeaders();

  /// Asks the server for a Checkout session for [planId] and returns its URL.
  /// Throws [SignInRequiredException] while signed out.
  Future<Uri> createCheckout(String planId) async {
    final auth = await authHeaders();
    if (auth.isEmpty) throw const SignInRequiredException();
    final base = await getBaseUrl();
    final res = await ServerStatus.instance.track(_client
        .post(
          Uri.parse('$base/api/checkout'),
          headers: {'Content-Type': 'application/json', ...auth},
          body: jsonEncode({'planId': planId}),
        )
        .timeout(const Duration(seconds: 20)));
    if (res.statusCode == 401) {
      await _auth.clearLocal(); // the session expired
      throw const SignInRequiredException();
    }
    if (res.statusCode != 200 && res.statusCode != 201) {
      throw BillingException(_errorFrom(res));
    }
    final url = (jsonDecode(res.body) as Map<String, dynamic>)['url'];
    if (url is! String || url.isEmpty) {
      throw const BillingException('Checkout response had no url');
    }
    return Uri.parse(url);
  }

  /// Starts checkout for [planId] and opens it in the system browser.
  Future<void> startCheckout(String planId) async {
    final url = await createCheckout(planId);
    await openExternalUrl(url);
  }

  /// Sends a Google Play purchase token to the server, which checks it with
  /// Google and records Premium for the signed-in account ([PlayBilling]).
  /// Throws [PurchaseOwnedElsewhereException] when it belongs to another
  /// account, [SignInRequiredException] while signed out.
  Future<SubscriptionStatus> verifyGooglePurchase(String purchaseToken) async {
    final auth = await authHeaders();
    if (auth.isEmpty) throw const SignInRequiredException();
    final base = await getBaseUrl();
    final res = await ServerStatus.instance.track(_client
        .post(
          Uri.parse('$base/api/billing/google/verify'),
          headers: {'Content-Type': 'application/json', ...auth},
          body: jsonEncode({'purchaseToken': purchaseToken}),
        )
        .timeout(const Duration(seconds: 30)));
    if (res.statusCode == 401) {
      await _auth.clearLocal(); // the session expired
      throw const SignInRequiredException();
    }
    if (res.statusCode == 409) throw const PurchaseOwnedElsewhereException();
    if (res.statusCode != 200) throw BillingException(_errorFrom(res));
    final body = jsonDecode(res.body) as Map<String, dynamic>;
    final status = SubscriptionStatus.fromJson(
        (body['subscription'] as Map<String, dynamic>?) ?? const {});
    await _save(status);
    return status;
  }

  /// Google Play's page to change or cancel the subscription.
  static Uri playSubscriptionsUrl(String? planId) =>
      Uri.https('play.google.com', '/store/account/subscriptions', {
        'package': 'com.duastella.app',
        if (PlayBilling.productIds[planId] != null)
          'sku': PlayBilling.productIds[planId]!,
      });

  /// Fetches the signed-in account's subscription and stores the premium
  /// flag. Signed out (or with an expired session) there is no Premium.
  /// When the server can't be reached it throws [BillingOfflineException]
  /// and the cached flag (see [load]) stays as it was.
  Future<SubscriptionStatus> refreshStatus() async {
    const none = SubscriptionStatus(premium: false);
    final auth = await authHeaders();
    if (auth.isEmpty) {
      await _save(none);
      return none;
    }
    await load();
    final base = await getBaseUrl();
    final http.Response res;
    try {
      res = await ServerStatus.instance.track(_client
          .get(Uri.parse('$base/api/auth/me'), headers: auth)
          .timeout(const Duration(seconds: 20)));
    } catch (e) {
      throw BillingOfflineException('$e');
    }
    if (res.statusCode == 401) {
      await _auth.clearLocal(); // also clears the premium flag
      return none;
    }
    if (res.statusCode != 200) {
      throw BillingException(_errorFrom(res));
    }
    final body = jsonDecode(res.body) as Map<String, dynamic>;
    final status = SubscriptionStatus.fromJson(
        (body['subscription'] as Map<String, dynamic>?) ?? const {});
    await _save(status);
    return status;
  }

  /// Drops the cached premium flag (on sign-out).
  Future<void> clearPremium() =>
      _save(const SubscriptionStatus(premium: false));

  Future<void> _save(SubscriptionStatus status) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_premiumKey, status.premium);
    if (status.premium && status.plan != null) {
      await prefs.setString(_planKey, status.plan!);
    } else {
      await prefs.remove(_planKey);
    }
    if (status.premium && status.store != null) {
      await prefs.setString(_storeKey, status.store!);
    } else {
      await prefs.remove(_storeKey);
    }
    plan = status.premium ? status.plan : null;
    store = status.premium ? status.store : null;
    premium.value = status.premium;
    _loaded = true;
  }

  /// Opens [url] outside the app through the `calendaria/browser` channel.
  /// Throws [BillingException] if no platform handler could open it.
  Future<void> openExternalUrl(Uri url) async {
    bool opened = false;
    try {
      opened = await _browserChannel
              .invokeMethod<bool>('openUrl', {'url': url.toString()}) ??
          false;
    } on MissingPluginException {
      opened = false;
    } on PlatformException catch (e) {
      debugPrint('BillingService.openExternalUrl failed: $e');
      opened = false;
    }
    if (!opened) throw UnableToOpenUrlException(url);
  }

  static String _errorFrom(http.Response res) {
    try {
      final body = jsonDecode(res.body);
      if (body is Map && body['error'] is String) {
        return '${res.statusCode}: ${body['error']}';
      }
    } catch (_) {}
    return 'HTTP ${res.statusCode}';
  }
}

class BillingException implements Exception {
  final String message;
  const BillingException(this.message);
  @override
  String toString() => 'BillingException: $message';
}

/// The server couldn't be reached; the cached Premium flag is kept.
class BillingOfflineException extends BillingException {
  const BillingOfflineException(super.message);
}

/// Buying Premium needs a signed-in account; the UI opens the sign-in screen.
class SignInRequiredException extends BillingException {
  const SignInRequiredException() : super('Sign in required');
}

/// The checkout session exists but no browser could be launched (e.g. a
/// desktop build with no native handler); the UI offers to copy [url].
class UnableToOpenUrlException extends BillingException {
  final Uri url;
  UnableToOpenUrlException(this.url) : super('Could not open $url');
}
