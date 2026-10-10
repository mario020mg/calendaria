import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../l10n/l10n.dart';
import '../services/auth_service.dart';
import '../services/billing_service.dart';
import '../theme/app_theme.dart';
import 'sign_in_screen.dart';

/// One paid option shown on [PremiumScreen]. Its texts come from the app's
/// translations, by [id].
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

  String? badge(AppLocalizations l) => id == 'yearly' ? l.planYearlyBadge : null;
}

/// The three payment options (cycle #58, objective 5). `id` is the server's
/// `planId` (`server/src/plans.js`).
const premiumPlans = <PremiumPlan>[
  PremiumPlan(id: 'monthly'),
  PremiumPlan(id: 'yearly'),
  PremiumPlan(id: 'lifetime'),
];

/// The introduction's plan picker ([PremiumScreen.picker]): Free, Monthly
/// and Yearly. "free" is not a server plan; it buys nothing.
const pickerPlans = <PremiumPlan>[
  PremiumPlan(id: 'free'),
  PremiumPlan(id: 'monthly'),
  PremiumPlan(id: 'yearly'),
];

/// Monetization page (cycle #58, objective 5): what Premium adds, the three
/// plans, and a single "Continuar" action. Pushed from `SettingsScreen`'s
/// "⭐ Calendaria Duastella Premium" row. Premium needs an account: signed
/// out, "Continuar" first opens [SignInScreen]. Then it calls [onPurchase] — by default
/// [BillingService.startCheckout], which asks the server for a Stripe
/// Checkout session and opens it in the browser. When the user comes back to
/// the app (or taps "Ya he pagado"), the subscription status is re-fetched
/// and the cached premium flag ([BillingService.premium]) updated.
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
      {super.key, this.onPurchase, this.billing, this.auth, this.picker = false});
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

  List<PremiumPlan> get _plans => widget.picker ? pickerPlans : premiumPlans;

  @override
  void initState() {
    super.initState();
    _billing = widget.billing ?? BillingService.instance;
    _auth = widget.auth ?? AuthService.instance;
    _auth.load();
    WidgetsBinding.instance.addObserver(this);
    if (widget.picker) _billing.premium.addListener(_onPremiumChanged);
    _billing.load().then((_) => _refresh(silent: true));
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _billing.premium.removeListener(_onPremiumChanged);
    super.dispose();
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
    final onPurchase =
        widget.onPurchase ?? (PremiumPlan p) => _billing.startCheckout(p.id);
    if (!await _ensureSignedIn() || !mounted) return;
    // Signing in may have brought Premium along (bought on another device).
    if (_billing.premium.value) return;
    setState(() => _purchasing = true);
    try {
      await onPurchase(plan);
      _awaitingPayment = true;
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(context.l10n.premiumCompleteInBrowser),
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
    final plan = premiumPlans.where((p) => p.id == _billing.plan).firstOrNull;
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
    final benefits = [l.premiumBenefit1, l.premiumBenefit2, l.premiumBenefit3];
    return Scaffold(
      appBar: AppBar(
          title: Text(widget.picker ? l.onboardingPlansTitle : l.premiumTitle)),
      body: ValueListenableBuilder<bool>(
        valueListenable: _billing.premium,
        builder: (context, isPremium, _) =>
            ListView(padding: const EdgeInsets.all(16), children: [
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
              onPressed: _checking ? null : () => _refresh(silent: false),
              child: Text(_checking ? l.checking : l.premiumAlreadyPaid),
            ),
          ],
        ]),
      ),
    );
  }
}
