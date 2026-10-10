import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../l10n/l10n.dart';
import '../services/plan_notifications.dart';
import '../services/setup_guide.dart';
import '../theme/app_theme.dart';
import 'sign_in_screen.dart';

/// The introduction: a quick "how to use the app", one page per tab in the
/// order the user sets things up (objectives, fixed week, events of the
/// year, then Today), each showing the tab's own bottom-bar icon; then the
/// notification permission and the optional account. "Start setup" hands
/// over to the step-by-step [SetupGuide], which opens each tab in turn and
/// waits for the user to write in it. Shown once on first launch
/// ([OnboardingScreen.isDone]) and again from Settings. [onDone] runs on
/// "Start setup" or "Skip".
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

/// One page: the tab's icon (or a symbol), a title and what to do there.
class _Page {
  final IconData icon;
  final String? tab;
  final String title;
  final String text;
  const _Page(this.icon, this.title, this.text, {this.tab});
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _pages = PageController();
  int _index = 0;
  bool? _notificationsAllowed;

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  Future<void> _finish({required bool guide}) async {
    try {
      await OnboardingScreen.markDone();
      if (guide) await SetupGuide.instance.start();
    } catch (e) {
      debugPrint('OnboardingScreen._finish failed: $e');
    }
    widget.onDone();
  }

  Future<void> _allowNotifications() async {
    final allowed = await PlanNotifications.instance.requestPermission();
    if (mounted) setState(() => _notificationsAllowed = allowed);
  }

  Future<void> _signIn() async {
    await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => const SignInScreen()),
    );
  }

  void _nextPage() => _pages.nextPage(
      duration: const Duration(milliseconds: 300), curve: Curves.easeOut);

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final pages = [
      _Page(Icons.auto_awesome, l.onboardingWelcomeTitle, l.howtoWelcomeText),
      _Page(Icons.trending_up, l.howtoObjectivesTitle,
          l.howtoObjectivesText(l.navObjectives),
          tab: l.navObjectives),
      _Page(Icons.view_week, l.howtoWeekTitle, l.howtoWeekText(l.navWeek),
          tab: l.navWeek),
      _Page(Icons.event, l.howtoEventsTitle, l.howtoEventsText(l.navEvents),
          tab: l.navEvents),
      _Page(Icons.today, l.howtoTodayTitle,
          l.howtoTodayText(l.navToday, l.generatePlanToday),
          tab: l.navToday),
      _Page(Icons.notifications_active, l.howtoNotifTitle, l.howtoNotifText),
      _Page(Icons.person_outline, l.howtoAccountTitle, l.howtoAccountText),
    ];
    final notifPage = pages.length - 2;
    final last = _index == pages.length - 1;

    final Widget primary;
    if (last) {
      primary = ElevatedButton(
          onPressed: () => _finish(guide: true),
          child: Text(l.howtoStartSetup));
    } else if (_index == notifPage && _notificationsAllowed == null) {
      primary = ElevatedButton.icon(
          onPressed: () async {
            await _allowNotifications();
            _nextPage();
          },
          icon: const Icon(Icons.notifications_active_outlined),
          label: Text(l.howtoNotifAllow));
    } else {
      primary = ElevatedButton(
          onPressed: _nextPage, child: Text(l.onboardingNext));
    }

    return Scaffold(
      body: SafeArea(
        child: Column(children: [
          Align(
            alignment: Alignment.centerRight,
            child: last
                ? const SizedBox(height: 48)
                : TextButton(
                    onPressed: () => _finish(guide: false),
                    child: Text(l.onboardingSkip)),
          ),
          Expanded(
            child: PageView(
              controller: _pages,
              onPageChanged: (i) => setState(() => _index = i),
              children: [for (final p in pages) _pageView(p)],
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
                if (last)
                  TextButton(onPressed: _signIn, child: Text(l.signInTitle))
                else if (_index == notifPage && _notificationsAllowed != null)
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
          // A tab page shows the tab as it looks in the bottom bar, so the
          // user knows where to tap.
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
            decoration: BoxDecoration(
              color: AppColors.surfaceHigh,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                  color: p.tab != null ? AppColors.violet : AppColors.outline),
            ),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Icon(p.icon, size: 48, color: AppColors.violet),
              if (p.tab != null) ...[
                const SizedBox(height: 6),
                Text(p.tab!,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, color: AppColors.onBg)),
              ],
            ]),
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
