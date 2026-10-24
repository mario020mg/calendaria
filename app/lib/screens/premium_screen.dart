import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../l10n/l10n.dart';
import '../services/auth_service.dart';
import '../services/billing_service.dart';
import '../services/play_billing.dart';
import '../theme/app_theme.dart';
import '../widgets/fit_page.dart';
import '../widgets/privacy_claims.dart';
import 'sign_in_screen.dart';

/// One option shown on [PremiumScreen]. Its texts come from the app's
/// translations, by [id]. `lifetime` is no longer sold, but earlier
/// purchases still show its name.
class PremiumPlan {
  final String id;
  const PremiumPlan({required this.id});

  String title(AppLocalizations l) => switch (id) {
        'free' => l.planFree,
        'monthly' => l.planMonthly,
        'yearly' => l.planYearly,
        _ => l.planLifetime,
      };

  String price(AppLocalizations l) => switch (id) {
        'free' => '',
        'monthly' => l.planMonthlyPrice,
        'yearly' => l.planYearlyPrice,
        _ => l.planLifetimePrice,
      };

  String detail(AppLocalizations l) => switch (id) {
        'free' => l.planFreeDetail,
        'monthly' => l.planMonthlyDetail,
        'yearly' => l.planYearlyDetail,
        _ => l.planLifetimeDetail,
      };

  String? badge(AppLocalizations l) =>
      id == 'yearly' ? l.planYearlyBadge : null;
}

/// The payment options: Monthly and Yearly subscriptions. `id` is the
/// server's `planId` (`server/src/plans.js`).
const premiumPlans = <PremiumPlan>[
  PremiumPlan(id: 'monthly'),
  PremiumPlan(id: 'yearly'),
];

/// The introduction's plan picker ([PremiumScreen.picker]): Free, Monthly
/// and Yearly. "free" is not a server plan; it buys nothing.
const pickerPlans = <PremiumPlan>[
  PremiumPlan(id: 'free'),
  PremiumPlan(id: 'monthly'),
  PremiumPlan(id: 'yearly'),
];

/// Monetization page (cycle #58, objective 5): what Premium adds, the two
/// plans, and a single "Continuar" action. Pushed from `SettingsScreen`'s
/// "⭐ Calendaria Duastella Premium" row. Premium needs an account: signed
/// out, "Continuar" first opens [SignInScreen]. Then it calls [onPurchase].
/// By default, on Android that is [PlayBilling.buy]: Google Play's payment
/// sheet, whose outcome arrives on [PlayBilling.results] once the server
/// has checked the purchase; "Ya he pagado" restores the account's Google
/// Play purchases. Elsewhere it is [BillingService.startCheckout], which
/// opens a Stripe Checkout in the browser; when the user comes back to the
/// app (or taps "Ya he pagado"), the subscription status is re-fetched and
/// the cached premium flag ([BillingService.premium]) updated. A Google Play
/// subscription shows "Gestionar suscripción", which opens Google Play.
///
/// With [picker] (the introduction, after signing in for DuaStella AI) it
/// shows [pickerPlans] instead: "Continuar" on Free pops `false`, and it
/// pops `true` as soon as Premium is active.
class PremiumScreen extends StatefulWidget {
  final Future<void> Function(PremiumPlan plan)? onPurchase;
  final BillingService? billing;
  final AuthService? auth;
  final bool picker;
  const PremiumScreen(
      {super.key,
      this.onPurchase,
      this.billing,
      this.auth,
      this.picker = false});
  @override
  State<PremiumScreen> createState() => _PremiumScreenState();
}

class _PremiumScreenState extends State<PremiumScreen>
    with WidgetsBindingObserver {
  // The yearly plan is preselected: it's the recommended option.
  String _selectedId = premiumPlans[1].id;
  bool _purchasing = false;
  bool _checking = false;
  // Set once a checkout was opened, so returning to the app re-checks.
  bool _awaitingPayment = false;
  late final BillingService _billing;
  late final AuthService _auth;
  bool _popped = false;
  StreamSubscription<PlayPurchaseResult>? _playResults;

  List<PremiumPlan> get _plans => widget.picker ? pickerPlans : premiumPlans;

  // Google Play, unless a test injected its own purchase.
  bool get _usesPlay => widget.onPurchase == null && PlayBilling.supported;

  @override
  void initState() {
    super.initState();
    _billing = widget.billing ?? BillingService.instance;
    _auth = widget.auth ?? AuthService.instance;
    _auth.load();
    WidgetsBinding.instance.addObserver(this);
    if (widget.picker) _billing.premium.addListener(_onPremiumChanged);
    if (_usesPlay) {
      _playResults = PlayBilling.instance.results.listen(_onPlayResult);
    }
    _billing.load().then((_) => _refresh(silent: true));
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _billing.premium.removeListener(_onPremiumChanged);
    _playResults?.cancel();
    super.dispose();
  }

  void _onPlayResult(PlayPurchaseResult result) {
    if (!mounted) return;
    final l = context.l10n;
    final message = switch (result) {
      PlayPurchaseResult.activated => '✅ ${l.premiumActivated}',
      PlayPurchaseResult.pending => l.premiumPending,
      PlayPurchaseResult.canceled => null,
      PlayPurchaseResult.otherAccount => l.premiumOtherAccount,
      PlayPurchaseResult.failed => l.premiumPaymentFailed,
    };
    if (message != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(message)));
    }
  }

  /// "Ya he pagado": with Google Play, asks it for the account's purchases
  /// again (they are checked by the server); then re-reads the status.
  Future<void> _alreadyPaid() async {
    if (_usesPlay) {
      try {
        await PlayBilling.instance.restore();
      } catch (e) {
        debugPrint('PremiumScreen restore failed: $e');
      }
    }
    await _refresh(silent: false);
  }

  Future<void> _manageSubscription() async {
    try {
      await _billing
          .openExternalUrl(BillingService.playSubscriptionsUrl(_billing.plan));
    } catch (e) {
      debugPrint('PremiumScreen manage failed: $e');
    }
  }

  /// The picker is done once Premium is active.
  void _onPremiumChanged() {
    if (_billing.premium.value) _pop(true);
  }

  void _pop(bool premium) {
    if (_popped || !mounted) return;
    _popped = true;
    Navigator.of(context).pop(premium);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && _awaitingPayment) {
      _refresh(silent: false);
    }
  }

  Future<void> _refresh({required bool silent}) async {
    if (_checking || !mounted) return;
    setState(() => _checking = true);
    try {
      final status = await _billing.refreshStatus();
      if (status.premium) _awaitingPayment = false;
      if (mounted && !silent) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(status.premium
              ? '✅ ${context.l10n.premiumActivated}'
              : context.l10n.premiumNoPaymentYet),
        ));
      }
    } catch (e) {
      debugPrint('PremiumScreen._refresh failed: $e');
      if (mounted && !silent) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(context.l10n.premiumCheckFailed),
        ));
      }
    } finally {
      if (mounted) setState(() => _checking = false);
    }
  }

  /// Premium belongs to an account: opens the sign-in screen and says
  /// whether the user is now signed in.
  Future<bool> _ensureSignedIn() async {
    if (await _auth.token() != null) return true;
    if (!mounted) return false;
    final signedIn = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => SignInScreen(auth: _auth)),
    );
    return signedIn == true;
  }

  Future<void> _continue() async {
    if (_purchasing) return;
    if (_selectedId == 'free') {
      _pop(false);
      return;
    }
    final plan = _plans.firstWhere((p) => p.id == _selectedId);
    if (!await _ensureSignedIn() || !mounted) return;
    // Signing in may have brought Premium along (bought on another device).
    if (_billing.premium.value) return;
    setState(() => _purchasing = true);
    try {
      if (_usesPlay) {
        // Google Play's sheet; the outcome comes through _onPlayResult.
        await PlayBilling.instance.buy(plan.id);
      } else {
        final onPurchase = widget.onPurchase ??
            (PremiumPlan p) => _billing.startCheckout(p.id);
        await onPurchase(plan);
        _awaitingPayment = true;
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(context.l10n.premiumCompleteInBrowser),
          ));
        }
      }
    } on PlayUnavailableException {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(context.l10n.premiumStoreUnavailable),
        ));
      }
    } on SignInRequiredException {
      // The session expired meanwhile: sign in again, then tap again.
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(context.l10n.premiumSignInNeeded),
        ));
      }
    } on UnableToOpenUrlException catch (e) {
      // The checkout exists but no browser opened: hand the link over.
      await Clipboard.setData(ClipboardData(text: e.url.toString()));
      _awaitingPayment = true;
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(context.l10n.premiumLinkCopied),
        ));
      }
    } catch (e) {
      debugPrint('PremiumScreen._continue failed: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.premiumPaymentFailed)),
        );
      }
    } finally {
      if (mounted) setState(() => _purchasing = false);
    }
  }

  Widget _activeCard() {
    final l = context.l10n;
    // Any plan id, so a legacy `lifetime` purchase still shows its name.
    final id = _billing.plan;
    final plan = id == null ? null : PremiumPlan(id: id);
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: AppColors.teal, width: 2),
      ),
      child: ListTile(
        leading: const Icon(Icons.verified, color: AppColors.teal),
        title: Text(l.premiumActive,
            style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(plan == null
            ? l.premiumThanks
            : l.premiumThanksPlan(plan.title(l))),
        // Changing or cancelling a Google Play subscription happens in
        // Google Play.
        trailing: _billing.store == 'google' && PlayBilling.supported
            ? TextButton(
                onPressed: _manageSubscription,
                child: Text(l.premiumManage),
              )
            : null,
      ),
    );
  }

  Widget _planCard(PremiumPlan plan) {
    final l = context.l10n;
    final badge = plan.badge(l);
    final selected = plan.id == _selectedId;
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: selected ? AppColors.violet : AppColors.outline,
          width: selected ? 2 : 1,
        ),
      ),
      child: ListTile(
        onTap: () => setState(() => _selectedId = plan.id),
        leading: Icon(
          selected ? Icons.radio_button_checked : Icons.radio_button_off,
          color: selected ? AppColors.violet : AppColors.onSurface,
        ),
        title: Row(children: [
          Text(plan.title(l),
              style: const TextStyle(fontWeight: FontWeight.bold)),
          if (badge != null) ...[
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.tealDim,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(badge,
                  style: const TextStyle(color: AppColors.teal, fontSize: 12)),
            ),
          ],
        ]),
        subtitle: Text(plan.price(l).isEmpty
            ? plan.detail(l)
            : '${plan.price(l)}\n${plan.detail(l)}'),
        isThreeLine: plan.price(l).isNotEmpty,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final benefits = [l.premiumBenefit1, l.premiumBenefit2];
    return Scaffold(
      appBar: AppBar(
          title: Text(widget.picker ? l.onboardingPlansTitle : l.premiumTitle)),
      body: ValueListenableBuilder<bool>(
        valueListenable: _billing.premium,
        builder: (context, isPremium, _) => FitPage(
          padding: const EdgeInsets.all(16),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            if (isPremium) ...[
              _activeCard(),
              const SizedBox(height: 16),
            ],
            Text(l.premiumHeadline,
                style:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            for (final b in benefits)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(children: [
                  const Icon(Icons.check, color: AppColors.success, size: 18),
                  const SizedBox(width: 8),
                  Expanded(child: Text(b)),
                ]),
              ),
            const SizedBox(height: 12),
            // The free promise, in both the Premium screen and the picker.
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.teal),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(children: [
                const Icon(Icons.favorite_outline,
                    color: AppColors.teal, size: 18),
                const SizedBox(width: 8),
                Expanded(child: Text(l.premiumFreePromise)),
              ]),
            ),
            // The introduction's hours page showed these a moment before: the
            // picker leaves them out so the plans fit on one screen.
            if (!widget.picker) ...[
              const SizedBox(height: 12),
              const PrivacyClaims(),
            ],
            if (!isPremium) ...[
              const SizedBox(height: 16),
              for (final plan in _plans) _planCard(plan),
              const SizedBox(height: 16),
              ValueListenableBuilder<Account?>(
                valueListenable: _auth.account,
                builder: (context, account, _) => account != null
                    ? const SizedBox.shrink()
                    : Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Row(children: [
                          const Icon(Icons.person_outline,
                              color: AppColors.onSurface, size: 18),
                          const SizedBox(width: 8),
                          Expanded(
                              child: Text(l.premiumSignInNeeded,
                                  style: const TextStyle(
                                      color: AppColors.onSurface))),
                        ]),
                      ),
              ),
              ElevatedButton(
                onPressed: _purchasing ? null : _continue,
                child: Text(_purchasing ? l.processing : l.continueLabel),
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: _checking ? null : _alreadyPaid,
                child: Text(_checking ? l.checking : l.premiumAlreadyPaid),
              ),
            ],
          ]),
        ),
      ),
    );
  }
}
