import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../db/repository.dart';
import '../l10n/l10n.dart';
import '../models/models.dart';
import '../services/ai_service.dart';
import '../services/auth_service.dart';
import '../services/billing_service.dart';
import '../services/plan_notifications.dart';
import '../services/setup_guide.dart';
import '../theme/app_theme.dart';
import '../widgets/ai_mode_tile.dart';
import 'premium_screen.dart';
import 'sign_in_screen.dart';

/// The introduction: a single welcome page (the app plans your day from
/// your objectives, dates, routine and energy, using AI), the AI choice
/// ([AiChoice]: DuaStella's, your own key, or later), then the account and,
/// after it, the notification permission (a reminder
/// when each plan block starts; if refused, a note that it can be turned on
/// later in Settings). There is no per-tab
/// tutorial: "Start setup" hands over to the step-by-step [SetupGuide],
/// which opens each tab in turn and waits for the user to write in it.
/// Shown once on first launch ([OnboardingScreen.isDone]) and again from
/// Settings. There is no "Skip"; [onDone] runs on "Start setup".
///
/// The account page depends on the AI choice. With your own key or "Luego"
/// it offers sign-in and "Ahora no". With DuaStella AI there is no "Ahora
/// no": after signing in come the plans (Free, Monthly, Yearly —
/// [PremiumScreen.picker]); Free says DuaStella AI needs Premium and goes
/// back to the AI choice. The page can't be passed until the account has
/// Premium.
class OnboardingScreen extends StatefulWidget {
  final VoidCallback onDone;
  const OnboardingScreen({super.key, required this.onDone});

  static const _doneKey = 'onboarding_done';

  /// Whether the introduction was already seen on this install.
  static Future<bool> isDone() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getBool(_doneKey) ?? false;
    } catch (_) {
      return true; // never block the app on it
    }
  }

  static Future<void> markDone() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_doneKey, true);
  }

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

/// One page: a symbol, a title and its text.
class _Page {
  final IconData icon;
  final String title;
  final String text;
  const _Page(this.icon, this.title, this.text);
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _pages = PageController();
  int _index = 0;
  bool? _notificationsAllowed;
  // The AI choice's page; "Next" stays off there until a choice is saved.
  static const _aiPage = 1;
  // The account page; with DuaStella AI it can't be passed without an
  // account and Premium.
  static const _accountPage = 2;
  AiMode? _aiMode;
  // Bumped to rebuild [AiChoice] from what's saved (after Free cleared it).
  int _aiChoiceRound = 0;
  final _auth = AuthService.instance;
  final _billing = BillingService.instance;
  // The AI mode saved before this introduction (it is seen again from
  // Settings); "Gratis" puts it back instead of leaving no mode at all.
  AiMode? _modeBefore;

  @override
  void initState() {
    super.initState();
    _auth.account.addListener(_onAccountChanged);
    _billing.premium.addListener(_onAccountChanged);
    _readSaved();
  }

  /// Seen again: keeps the saved AI mode, and shows notifications already
  /// allowed instead of asking for them.
  Future<void> _readSaved() async {
    try {
      _modeBefore = await AiService.savedAiMode();
    } catch (e) {
      debugPrint('OnboardingScreen._readSaved failed: $e');
    }
    final allowed = await PlanNotifications.instance.isAllowed();
    if (allowed && mounted && _notificationsAllowed == null) {
      setState(() => _notificationsAllowed = true);
    }
  }

  @override
  void dispose() {
    _auth.account.removeListener(_onAccountChanged);
    _billing.premium.removeListener(_onAccountChanged);
    _pages.dispose();
    super.dispose();
  }

  void _onAccountChanged() {
    if (mounted) setState(() {});
  }

  /// Whether the account page can be passed: always, except with DuaStella
  /// AI, which needs an account and Premium.
  bool get _accountDone =>
      _aiMode != AiMode.duastella ||
      (_auth.account.value != null && _billing.premium.value);

  Future<void> _finish() async {
    try {
      await OnboardingScreen.markDone();
      await SetupGuide.instance.start();
    } catch (e) {
      debugPrint('OnboardingScreen._finish failed: $e');
    }
    widget.onDone();
  }

  Future<void> _allowNotifications() async {
    final allowed = await PlanNotifications.instance.requestPermission();
    if (mounted) setState(() => _notificationsAllowed = allowed);
  }

  /// Opens [SignInScreen]; with DuaStella AI, signing in leads on to the
  /// plans (unless the account already has Premium).
  Future<void> _signIn() async {
    final signedIn = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => SignInScreen(auth: _auth)),
    );
    if (signedIn != true || !mounted) return;
    if (_aiMode == AiMode.duastella && !_billing.premium.value) {
      await _pickPlan();
    } else if (_accountDone) {
      _nextPage();
    }
  }

  /// The plans: Free, Monthly, Yearly ([PremiumScreen.picker]). Premium
  /// moves on; Free says DuaStella AI needs Premium, forgets the AI choice
  /// (or puts back the one saved before this introduction) and goes back
  /// to it.
  Future<void> _pickPlan() async {
    final premium = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
          builder: (_) =>
              PremiumScreen(picker: true, billing: _billing, auth: _auth)),
    );
    if (!mounted) return;
    if (premium == true) {
      _nextPage();
      return;
    }
    if (premium != false) return; // closed with the back arrow
    final l = context.l10n;
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        content: Text(l.onboardingFreeNeedsPremium),
        actions: [
          TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: Text(l.continueLabel)),
        ],
      ),
    );
    final before = _modeBefore;
    try {
      if (before != null && before != AiMode.duastella) {
        await AiService.saveAiMode(before);
      } else {
        await AiService.clearAiMode();
      }
    } catch (e) {
      debugPrint('OnboardingScreen._pickPlan failed: $e');
    }
    if (!mounted) return;
    setState(() {
      _aiMode = null;
      _aiChoiceRound++;
    });
    _pages.animateToPage(_aiPage,
        duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
  }

  void _nextPage() => _pages.nextPage(
      duration: const Duration(milliseconds: 300), curve: Curves.easeOut);

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final pages = <Widget>[
      _pageView(_Page(Icons.auto_awesome, l.onboardingWelcomeTitle,
          l.onboardingWelcomeText)),
      AiChoice(
          key: ValueKey(_aiChoiceRound),
          onChanged: (mode) => setState(() => _aiMode = mode)),
      _pageView(_aiMode == AiMode.duastella
          ? _Page(Icons.person_outline, l.onboardingAccountRequiredTitle,
              l.onboardingAccountRequiredText)
          : _Page(
              Icons.person_outline, l.howtoAccountTitle, l.howtoAccountText)),
      _pageView(_Page(
          Icons.notifications_active, l.howtoNotifTitle, l.howtoNotifText)),
    ];
    final last = _index == pages.length - 1;
    final account = _auth.account.value;

    final Widget primary;
    Widget? secondary;
    if (_index == _accountPage && account == null) {
      // Signed out: signing in comes first. "Ahora no" skips it, except
      // with DuaStella AI, which needs the account.
      primary = ElevatedButton(onPressed: _signIn, child: Text(l.signInTitle));
      if (_aiMode != AiMode.duastella) {
        secondary =
            TextButton(onPressed: _nextPage, child: Text(l.notNow));
      }
    } else if (_index == _accountPage && account != null) {
      primary = ElevatedButton(
          onPressed: _accountDone ? _nextPage : _pickPlan,
          child: Text(_accountDone ? l.onboardingNext : l.onboardingPlansTitle));
      secondary = Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Text(l.accountSignedInAs(account.email),
            textAlign: TextAlign.center,
            style: const TextStyle(color: AppColors.onSurface)),
      );
    } else if (last && _notificationsAllowed == null) {
      // The notification page is last: ask the system first, then show
      // the answer and "Start setup".
      primary = ElevatedButton.icon(
          onPressed: _allowNotifications,
          icon: const Icon(Icons.notifications_active_outlined),
          label: Text(l.howtoNotifAllow));
    } else if (last) {
      primary = ElevatedButton(
          onPressed: _finish,
          child: Text(l.howtoStartSetup));
    } else {
      primary = ElevatedButton(
          onPressed: _index == _aiPage && _aiMode == null ? null : _nextPage,
          child: Text(l.onboardingNext));
    }

    return Scaffold(
      body: SafeArea(
        child: Column(children: [
          // No "Skip": the guide after the introduction is compulsory.
          const SizedBox(height: 48),
          Expanded(
            child: PageView(
              controller: _pages,
              onPageChanged: (i) {
                setState(() => _index = i);
                // No swiping past the AI choice before one is saved, nor
                // past the account without what DuaStella AI needs.
                final stop = i > _aiPage && _aiMode == null
                    ? _aiPage
                    : i > _accountPage && !_accountDone
                        ? _accountPage
                        : null;
                if (stop != null) {
                  _pages.animateToPage(stop,
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeOut);
                }
              },
              children: pages,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var i = 0; i < pages.length; i++)
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: i == _index ? 20 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: i == _index ? AppColors.violet : AppColors.outline,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                primary,
                if (secondary != null)
                  secondary
                else if (last && _notificationsAllowed != null)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    child: Text(
                      _notificationsAllowed!
                          ? '✅ ${l.howtoNotifAllowed}'
                          : l.howtoNotifLater,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: AppColors.onSurface),
                    ),
                  )
                else
                  const SizedBox(height: 48),
              ],
            ),
          ),
        ]),
      ),
    );
  }

  Widget _pageView(_Page p) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
            decoration: BoxDecoration(
              color: AppColors.surfaceHigh,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.outline),
            ),
            child: Icon(p.icon, size: 48, color: AppColors.violet),
          ),
          const SizedBox(height: 28),
          Text(p.title,
              textAlign: TextAlign.center,
              style:
                  const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Text(p.text,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, color: AppColors.onSurface)),
        ],
      ),
    );
  }
}

/// The introduction's AI page: DuaStella's AI (account + Premium), your own
/// Anthropic/OpenAI key, or "Luego" (plans by rules; change it in Settings →
/// AI). DuaStella and "Luego" are saved on tap; your own key only once a
/// live call accepted it ([AiService.checkApiKey]), and then the key is
/// kept on this device only ([SharedPrefsKeyStore]). [onChanged] gives the
/// saved mode when it is the one on screen (else null), for "Next" and the
/// account page. A choice saved before (the introduction seen again) shows
/// as chosen.
class AiChoice extends StatefulWidget {
  final ValueChanged<AiMode?> onChanged;
  const AiChoice({super.key, required this.onChanged});

  @override
  State<AiChoice> createState() => _AiChoiceState();
}

class _AiChoiceState extends State<AiChoice> {
  final _ai = AiService();
  final _keyCtrl = TextEditingController();
  AiMode? _saved;
  AiMode? _selected;
  AIProvider _provider = AIProvider.anthropic;
  bool _checking = false;
  String? _keyMessage;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _keyCtrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final saved = await AiService.savedAiMode();
      final cfg = await Repository.instance.userConfig.getConfig();
      final key = await _ai.getApiKey(cfg.aiProvider);
      // Installs from before the choice existed have no mode saved but use
      // their own key ([AiService.getAiMode]); show that as chosen.
      final mode = saved ??
          (key != null && key.isNotEmpty ? AiMode.ownKey : null);
      if (!mounted) return;
      setState(() {
        _saved = _selected = mode;
        _provider = cfg.aiProvider;
        _keyCtrl.text = key ?? '';
      });
      widget.onChanged(mode);
    } catch (e) {
      debugPrint('AiChoice._load failed: $e');
    }
  }

  Future<void> _select(AiMode mode) async {
    setState(() {
      _selected = mode;
      _keyMessage = null;
    });
    if (mode == AiMode.ownKey) {
      // Saved only after the key is checked.
      widget.onChanged(_saved == AiMode.ownKey ? AiMode.ownKey : null);
      return;
    }
    try {
      await AiService.saveAiMode(mode);
      if (!mounted) return;
      setState(() => _saved = mode);
      widget.onChanged(_selected == mode ? mode : null);
    } catch (e) {
      debugPrint('AiChoice._select failed: $e');
      if (mounted) setState(() => _keyMessage = context.l10n.saveError);
    }
  }

  Future<void> _onProviderChanged(AIProvider provider) async {
    setState(() {
      _provider = provider;
      _keyMessage = null;
      _keyCtrl.clear();
    });
    final key = await _ai.getApiKey(provider);
    if (mounted && _provider == provider) {
      setState(() => _keyCtrl.text = key ?? '');
    }
  }

  /// Checks the key with a live call; if it works, saves it (on the device
  /// only), the provider (and its default model if it changed) and the mode.
  Future<void> _checkAndSave() async {
    final l = context.l10n;
    final key = _keyCtrl.text.trim();
    if (key.isEmpty) return;
    final provider = _provider;
    setState(() {
      _checking = true;
      _keyMessage = null;
    });
    String message;
    try {
      if (await _ai.checkApiKey(provider, key)) {
        await _ai.saveApiKey(provider, key);
        final dao = Repository.instance.userConfig;
        final cfg = await dao.getConfig();
        if (cfg.aiProvider != provider) {
          await dao.saveConfig(cfg.copyWith(
              aiProvider: provider, aiModel: defaultModelFor(provider)));
        }
        await AiService.saveAiMode(AiMode.ownKey);
        _saved = AiMode.ownKey;
        message = '✅ ${l.aiKeyValid}';
      } else {
        message = l.aiKeyInvalid;
      }
    } catch (e) {
      debugPrint('AiChoice._checkAndSave failed: $e');
      message = AiService.describeError(e, l);
    }
    if (!mounted) return;
    setState(() {
      _checking = false;
      _keyMessage = message;
    });
    widget.onChanged(_selected == _saved ? _saved : null);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      children: [
        Text(l.aiChoiceTitle,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        Text(l.aiChoiceText,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 16, color: AppColors.onSurface)),
        const SizedBox(height: 16),
        for (final mode in AiMode.values) ...[
          AiModeTile(
              mode: mode,
              selected: _selected == mode,
              onTap: () => _select(mode)),
          if (mode == AiMode.ownKey && _selected == AiMode.ownKey)
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 4, 8, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SegmentedButton<AIProvider>(
                    segments: const [
                      ButtonSegment(
                          value: AIProvider.anthropic,
                          label: Text('Anthropic')),
                      ButtonSegment(
                          value: AIProvider.openai, label: Text('OpenAI')),
                    ],
                    selected: {_provider},
                    onSelectionChanged: _checking
                        ? null
                        : (s) => _onProviderChanged(s.first),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _keyCtrl,
                    obscureText: true,
                    enabled: !_checking,
                    // An edited key isn't the checked one any more.
                    onChanged: (_) => setState(() => _keyMessage = null),
                    decoration: InputDecoration(
                      labelText: l.aiApiKeyLabel(
                          _provider == AIProvider.anthropic
                              ? 'Anthropic'
                              : 'OpenAI'),
                    ),
                  ),
                  const SizedBox(height: 8),
                  OutlinedButton(
                    onPressed: _checking || _keyCtrl.text.trim().isEmpty
                        ? null
                        : _checkAndSave,
                    child: Text(_checking ? l.aiKeyChecking : l.aiKeyCheck),
                  ),
                ],
              ),
            ),
        ],
        if (_keyMessage != null)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(_keyMessage!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: AppColors.onSurface)),
          ),
        const SizedBox(height: 16),
      ],
    );
  }
}
