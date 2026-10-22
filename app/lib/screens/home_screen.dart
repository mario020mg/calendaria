import 'dart:async';

import 'package:flutter/material.dart';
import '../db/repository.dart';
import '../l10n/l10n.dart';
import '../services/ai_service.dart';
import '../services/billing_service.dart';
import '../services/plan_notifications.dart';
import '../services/server_status.dart';
import '../services/setup_guide.dart';
import '../theme/app_theme.dart';
import '../widgets/guide_insight_sheets.dart';
import 'today_screen.dart';
import 'objective_screen.dart';
import 'events_screen.dart';
import 'templates_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with WidgetsBindingObserver {
  // Tab order of the bottom bar (then Semana = 3, Ajustes = 4).
  static const _today = 0, _objectives = 1, _events = 2;

  int _idx = 0;

  // Single instance shared across all screens that need it.
  final _aiService = AiService();

  late final List<Widget> _screens;

  /// Ticks each time the Objetivos tab is opened, so it re-reads progress
  /// that changed on other tabs (see ObjectivesScreen.refresh).
  final _objectivesOpened = ValueNotifier<int>(0);

  final _guide = SetupGuide.instance;
  // Whether the guide's current step already has something written, polled
  // while the guide runs (the tabs save straight to the database).
  bool _stepDone = false;
  Timer? _poll;

  @override
  void initState() {
    super.initState();
    _screens = [
      TodayScreen(aiService: _aiService),
      ObjectivesScreen(aiService: _aiService, refresh: _objectivesOpened),
      const EventsScreen(),
      const TemplatesScreen(),
      SettingsScreen(aiService: _aiService),
    ];
    _guide.addListener(_onGuideChanged);
    _guide.load();
    WidgetsBinding.instance.addObserver(this);
    _coach.addListener(_onCoachRequest);
    final pending = _coach.value;
    if (pending != null &&
        !pending.handled &&
        pending.action == CoachAction.moveLater) {
      _select(_today);
    }
  }

  final _coach = PlanNotifications.instance.coachRequest;

  /// A coach notification asked to move a block later: show Hoy, which
  /// does it (see TodayScreen).
  void _onCoachRequest() {
    final req = _coach.value;
    if (req == null || req.handled || req.action != CoachAction.moveLater) {
      return;
    }
    setState(() => _select(_today));
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _coach.removeListener(_onCoachRequest);
    _guide.removeListener(_onGuideChanged);
    _poll?.cancel();
    _objectivesOpened.dispose();
    super.dispose();
  }

  /// Back in the foreground while offline: check whether the server is
  /// reachable again.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed &&
        ServerStatus.instance.offline.value) {
      _retryServer();
    }
  }

  /// The offline badge's retry: once the server answers again, Premium is
  /// re-checked (until then its cached value stays).
  Future<void> _retryServer() async {
    if (!await ServerStatus.instance.recheck()) return;
    try {
      await BillingService.instance.refreshStatus();
    } catch (e) {
      debugPrint('HomeScreen._retryServer: premium refresh failed: $e');
    }
  }

  /// Shown above the bottom bar while the last server call failed. Nothing
  /// is blocked: plans, objectives, events and templates are all local.
  Widget _offlineBadge(BuildContext context) {
    final l = context.l10n;
    return Material(
      color: AppColors.surface,
      child: SafeArea(
        top: false,
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 2, 8, 2),
          child: Row(children: [
            const Icon(Icons.cloud_off, size: 16, color: AppColors.onSurface),
            const SizedBox(width: 8),
            Expanded(
              child: Text(l.offlineBadge,
                  style: const TextStyle(
                      color: AppColors.onSurface, fontSize: 12)),
            ),
            TextButton(
              style: TextButton.styleFrom(
                  visualDensity: VisualDensity.compact),
              onPressed: _retryServer,
              child: Text(l.retry),
            ),
          ]),
        ),
      ),
    );
  }

  int? _tabFor(GuideStep? step) => switch (step) {
        GuideStep.objectives => _objectives,
        GuideStep.events => _events,
        // Today, still empty: the user creates the day's plan with its button.
        GuideStep.today => _today,
        null => null,
      };

  /// A new guide step opens its tab and starts watching for its first entry.
  void _onGuideChanged() {
    final tab = _tabFor(_guide.step);
    _poll?.cancel();
    setState(() {
      _stepDone = false;
      if (tab != null) _select(tab);
    });
    if (_guide.step != null) {
      _checkStep();
      _poll = Timer.periodic(const Duration(seconds: 2), (_) => _checkStep());
    }
  }

  Future<void> _checkStep() async {
    final repo = Repository.instance;
    bool done;
    try {
      done = switch (_guide.step) {
        // Every objective has a deadline (it is required); only count the
        // ones that also have a metric to work on.
        GuideStep.objectives => (await repo.objective.getObjectives())
            .any((o) => o.metrics.isNotEmpty),
        GuideStep.events => (await repo.annualEvent.getEvents()).isNotEmpty,
        GuideStep.today => await repo.dayPlan
                .getPlanForDate(DateUtils.dateOnly(DateTime.now())) !=
            null,
        null => true,
      };
    } catch (e) {
      debugPrint('HomeScreen._checkStep failed: $e');
      done = false;
    }
    if (mounted && done != _stepDone) setState(() => _stepDone = done);
  }

  void _select(int i) {
    _idx = i;
    if (i == _objectives) _objectivesOpened.value++;
  }

  /// "Siguiente": after the objectives, first whether they fit in the free
  /// time; a "doesn't fit" the user wants to fix keeps them on the step.
  Future<void> _next() async {
    if (_guide.step == GuideStep.objectives && !await showFitSheet(context)) {
      return;
    }
    await _guide.next();
  }

  Widget? _guideBanner(BuildContext context) {
    final step = _guide.step;
    if (step == null) return null;
    final l = context.l10n;
    final (title, text) = switch (step) {
      GuideStep.objectives => (l.guideObjectivesTitle, l.guideObjectivesText),
      GuideStep.events => (l.guideEventsTitle, l.guideEventsText),
      GuideStep.today => (
          l.guideTodayStepTitle,
          l.guideTodayStepText(l.generatePlanToday)
        ),
    };
    // The last step (Today) ends the guide with "Done".
    final last = step == GuideStep.values.last;
    // The first time, only events can be skipped and the guide can't be
    // closed; a replay lifts both restrictions.
    final firstRun = _guide.firstRun;
    final canSkip = !firstRun || step == GuideStep.events;
    final waiting = switch (step) {
      // The step's text already says it.
      GuideStep.today => null,
      GuideStep.objectives => l.guideObjectivesWaiting,
      _ => l.guideWaiting,
    };
    return Material(
      color: AppColors.violetDim,
      child: SafeArea(
        top: false,
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 8, 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(children: [
                Text(l.guideStepOf(step.index + 1, GuideStep.values.length),
                    style: const TextStyle(
                        color: AppColors.teal,
                        fontSize: 12,
                        fontWeight: FontWeight.bold)),
                const Spacer(),
                if (!firstRun)
                  IconButton(
                    tooltip: l.guideExit,
                    visualDensity: VisualDensity.compact,
                    icon: const Icon(Icons.close, size: 18),
                    onPressed: _guide.finish,
                  )
                else
                  const SizedBox(height: 40),
              ]),
              Text(title,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(text, style: const TextStyle(color: AppColors.onBg)),
              Row(children: [
                TextButton(
                  onPressed: step.index > 0 ? _guide.back : null,
                  child: Text(l.back),
                ),
                if (!_stepDone && waiting != null)
                  Expanded(
                    child: Text(waiting,
                        style: const TextStyle(
                            color: AppColors.onSurface, fontSize: 12)),
                  )
                else
                  const Spacer(),
                if (canSkip)
                  TextButton(
                    onPressed: _guide.next,
                    child: Text(l.guideSkipStep),
                  ),
                FilledButton(
                  // The theme's full-width minimum can't be laid out in a
                  // Row: the button would get no size and never show.
                  style:
                      FilledButton.styleFrom(minimumSize: const Size(96, 44)),
                  onPressed: _stepDone ? _next : null,
                  child: Text(last ? l.guideDone : l.onboardingNext),
                ),
              ]),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final destinations = [
      (icon: Icons.today_outlined, activeIcon: Icons.today, label: l.navToday),
      (
        icon: Icons.trending_up_outlined,
        activeIcon: Icons.trending_up,
        label: l.navObjectives
      ),
      (icon: Icons.event_outlined, activeIcon: Icons.event, label: l.navEvents),
      (
        icon: Icons.view_week_outlined,
        activeIcon: Icons.view_week,
        label: l.navWeek
      ),
      (
        icon: Icons.settings_outlined,
        activeIcon: Icons.settings,
        label: l.navSettings
      ),
    ];
    final banner = _guideBanner(context);
    return Scaffold(
      body: IndexedStack(
        index: _idx,
        children: _screens,
      ),
      bottomNavigationBar: Column(mainAxisSize: MainAxisSize.min, children: [
        ValueListenableBuilder<bool>(
          valueListenable: ServerStatus.instance.offline,
          builder: (context, offline, _) =>
              offline ? _offlineBadge(context) : const SizedBox.shrink(),
        ),
        if (banner != null) banner,
        NavigationBar(
          selectedIndex: _idx,
          onDestinationSelected: (i) => setState(() => _select(i)),
          destinations: [
            for (final d in destinations)
              NavigationDestination(
                icon: Icon(d.icon),
                selectedIcon: Icon(d.activeIcon),
                label: d.label,
              ),
          ],
        ),
      ]),
    );
  }
}
