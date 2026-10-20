import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

import 'auth_service.dart';
import 'billing_service.dart';

/// What happened to a Google Play purchase, for [PremiumScreen]'s messages.
enum PlayPurchaseResult {
  /// The server checked it and Premium is active.
  activated,

  /// Google is still waiting for the payment (e.g. cash at a shop).
  pending,

  /// The user closed Google Play's sheet.
  canceled,

  /// The purchase was made from another DuaStella account.
  otherAccount,

  /// Google Play or our server failed.
  failed,
}

/// Premium on Android, through Google Play Billing. Google Play shows the
/// payment sheet; each purchase's token then goes to the server
/// (`POST /api/billing/google/verify`, `server/src/googlePlay.js`), which
/// checks it with Google before granting Premium to the signed-in account.
/// Only then is the purchase completed (acknowledged): Google refunds
/// purchases left unacknowledged for three days, so a failed check is
/// simply retried the next time the app starts.
///
/// Each purchase is tagged with the account id (`obfuscatedAccountId`), so
/// the server can tell which account it belongs to.
class PlayBilling {
  /// Play Console subscription product IDs, by server plan id. They match
  /// `GOOGLE_PLAY_PRODUCT_*` in `server/.env`.
  static const productIds = {
    'monthly': 'premium_monthly',
    'yearly': 'premium_yearly',
  };

  static final PlayBilling instance = PlayBilling();

  /// Google Play Billing is used on Android only; elsewhere Premium is
  /// bought through Stripe ([BillingService.startCheckout]).
  static bool get supported =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  final _results = StreamController<PlayPurchaseResult>.broadcast();
  StreamSubscription<List<PurchaseDetails>>? _subscription;

  /// One event per purchase update the user should hear about.
  Stream<PlayPurchaseResult> get results => _results.stream;

  /// Starts listening to Google Play's purchase updates. Called once at
  /// startup, so purchases finished while the app was closed (or whose
  /// check failed) are picked up too.
  void start() {
    if (!supported || _subscription != null) return;
    _subscription = InAppPurchase.instance.purchaseStream.listen(
      _onPurchases,
      onError: (Object e) => debugPrint('PlayBilling stream error: $e'),
    );
  }

  /// Opens Google Play's payment sheet for [planId] (`monthly`/`yearly`).
  /// The outcome arrives on [results]. Throws [SignInRequiredException]
  /// while signed out and [BillingException] if Google Play can't sell it.
  Future<void> buy(String planId) async {
    final account = AuthService.instance.account.value;
    if (account == null) throw const SignInRequiredException();
    final store = InAppPurchase.instance;
    if (!await store.isAvailable()) {
      throw const PlayUnavailableException();
    }
    final productId = productIds[planId];
    final response =
        await store.queryProductDetails({if (productId != null) productId});
    if (response.productDetails.isEmpty) {
      throw BillingException('Product $productId not found: ${response.error}');
    }
    await store.buyNonConsumable(
      purchaseParam: PurchaseParam(
        productDetails: response.productDetails.first,
        applicationUserName: account.id,
      ),
    );
  }

  /// Asks Google Play to send the account's active subscriptions again
  /// ("Ya he pagado"); they go through the same server check.
  Future<void> restore() async {
    if (!supported) return;
    await InAppPurchase.instance.restorePurchases(
        applicationUserName: AuthService.instance.account.value?.id);
  }

  Future<void> _onPurchases(List<PurchaseDetails> purchases) async {
    for (final p in purchases) {
      switch (p.status) {
        case PurchaseStatus.pending:
          _results.add(PlayPurchaseResult.pending);
        case PurchaseStatus.canceled:
          _results.add(PlayPurchaseResult.canceled);
        case PurchaseStatus.error:
          debugPrint('PlayBilling purchase error: ${p.error}');
          _results.add(PlayPurchaseResult.failed);
        case PurchaseStatus.purchased:
        case PurchaseStatus.restored:
          await _verify(p);
      }
    }
  }

  Future<void> _verify(PurchaseDetails p) async {
    try {
      final status = await BillingService.instance
          .verifyGooglePurchase(p.verificationData.serverVerificationData);
      if (p.pendingCompletePurchase) {
        await InAppPurchase.instance.completePurchase(p);
      }
      _results.add(status.premium
          ? PlayPurchaseResult.activated
          : PlayPurchaseResult.failed);
    } on PurchaseOwnedElsewhereException {
      // Not ours to complete: it belongs to the account that bought it.
      _results.add(PlayPurchaseResult.otherAccount);
    } catch (e) {
      // Left uncompleted, so the next start retries it.
      debugPrint('PlayBilling verify failed: $e');
      _results.add(PlayPurchaseResult.failed);
    }
  }
}

/// Google Play isn't available on this device (no Play Store, or signed out
/// of Google).
class PlayUnavailableException extends BillingException {
  const PlayUnavailableException() : super('Google Play is not available');
}

/// The server says the purchase was made from another DuaStella account.
class PurchaseOwnedElsewhereException extends BillingException {
  const PurchaseOwnedElsewhereException()
      : super('The purchase belongs to another account');
}
