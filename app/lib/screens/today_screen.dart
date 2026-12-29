import 'dart:async';
import 'package:ai_calendar/db/repository.dart';
import 'package:ai_calendar/services/calendar_engine/ai_context_builder.dart';
import 'package:ai_calendar/services/calendar_engine/goal_indicators.dart';
import 'package:ai_calendar/services/calendar_engine/time_utils.dart';
import 'package:ai_calendar/services/calendar_engine/objective_difficulty.dart';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import '../db/daos/annual_event_dao.dart';
import '../db/daos/day_plan_dao.dart';
import '../db/daos/objective_dao.dart';
import '../db/daos/user_config_dao.dart';
import '../db/daos/week_template_dao.dart';
import '../l10n/l10n.dart';
import '../models/goal_palette.dart';
import '../models/models.dart';

import '../services/ai_service.dart';
import '../services/month_planner.dart';
import '../services/calendar_sync_service.dart';
import '../services/calendar_sync_settings.dart';
import '../services/plan_notifications.dart';
import '../services/setup_guide.dart';
import '../services/today_widget.dart';
import '../services/yesterday_recap.dart';
import '../utils/number_input.dart';
import '../widgets/activation_chips.dart';
import '../widgets/animated_progress.dart';
import '../widgets/catch_up_sheet.dart';
import '../widgets/celebration.dart';
import '../widgets/count_up.dart';
import '../widgets/external_event_block.dart';
import '../widgets/goal_dot.dart';
import '../widgets/plan_breakdown_card.dart';
import '../widgets/timeline_block.dart';
import '../widgets/timeline_motion.dart';
import 'upcoming_months_screen.dart';

// ═══════════════════════════════════════════════════════════════════════════════
// TODAY SCREEN
// ═══════════════════════════════════════════════════════════════════════════════

/// The goal and indicator a plan block belongs to (through its `metricId`).
typedef BlockGoal = ({Objective objective, Metric metric});

class TodayScreen extends StatefulWidget {
  final DayPlanDao? dayPlanDao;
  final UserConfigDao? userConfigDao;
  final WeekTemplateDao? weekTemplateDao;
  final AnnualEventDao? annualEventDao;
  final ObjectiveDao? objectiveDao;
  final AiService? aiService;

  const TodayScreen({
    super.key,
    this.dayPlanDao,
    this.userConfigDao,
    this.weekTemplateDao,
    this.annualEventDao,
    this.objectiveDao,
    this.aiService,
  });
  @override
  State<TodayScreen> createState() => _TodayScreenState();
}

class _TodayScreenState extends State<TodayScreen> with WidgetsBindingObserver {
  // ── State ──────────────────────────────────────────────────────────────────
  DayPlan? _plan;
  bool _loading = true;
  bool _generating = false;
  // True only while _adjust() runs, so the FAB can tell "Ajustando…" apart
  // from a regenerate's "Generando…" (both set _generating).
  bool _adjusting = false;
  bool _reasoningExpanded = false;
  bool _warningsDismissed = false;
  Set<int> _doneBlocks = {}; // indices of completed blocks
  // Indicator id → its goal and indicator, built in _load() from the loaded
  // objectives, so each block's owner is a map lookup (no query per block).
  Map<int, BlockGoal> _goalByMetric = const {};
  // Meetings from the user's own calendars on _selectedDate, shown read-only
  // in the timeline. Empty while read sync is off.
  List<ExternalBusyBlock> _busy = const [];
  // Timeline motion: _generate bumps _planGeneration so every tile enters
  // again (staggered); _animateNewTiles is on after a plan change made on
  // this screen, so tiles that are new then fade/slide in, and off after a
  // plain load, so opening a day shows its plan at once.
  int _planGeneration = 0;
  bool _animateNewTiles = false;

  // ── DAOs & services ────────────────────────────────────────────────────────
  late final DayPlanDao _dayPlanDao;
  late final UserConfigDao _userConfigDao;
  late final WeekTemplateDao _weekTemplateDao;
  late final AnnualEventDao _annualEventDao;
  late final ObjectiveDao _objectiveDao;
  late final AiService _aiService;

  // ── Controllers ────────────────────────────────────────────────────────────
  final _promptCtrl = TextEditingController();
  final _adjustCtrl = TextEditingController();

  // ── Clock ticker ───────────────────────────────────────────────────────────
  late Timer _clockTimer;
  DateTime _now = DateTime.now();

  // The day being viewed/planned (date only). Starts at today; the AppBar's
  // arrows and date picker move it to a future day.
  DateTime _selectedDate = TimeUtils.planDay(DateTime.now());

  /// Whether [_load] has set [_selectedDate] from the usable hours yet.
  bool _dayResolved = false;

  /// Today's plan day: the day before until usable hours that run past
  /// midnight end (see TimeUtils.planDay).
  DateTime get _today => TimeUtils.planDay(_now);

  /// Now in minutes of [_today]'s plan: past 1440 after midnight.
  int get _nowMin => TimeUtils.planMinute(_now);

  bool get _isViewingToday => DateUtils.isSameDay(_selectedDate, _today);

  // Null for today, else the viewed day ("October 5") -- for the generate
  // copy, which has a "today" and an "other day" wording.
  String? get _otherDay => _isViewingToday
      ? null
      : DateFormat.MMMMd(context.dateLocale).format(_selectedDate);

  // ── Scroll ─────────────────────────────────────────────────────────────────
  final _scrollCtrl = ScrollController();

  @override
  void initState() {
    super.initState();
    _dayPlanDao = widget.dayPlanDao ?? Repository.instance.dayPlan;
    _userConfigDao = widget.userConfigDao ?? Repository.instance.userConfig;
    _weekTemplateDao =
        widget.weekTemplateDao ?? Repository.instance.weekTemplate;
    _annualEventDao = widget.annualEventDao ?? Repository.instance.annualEvent;
    _objectiveDao = widget.objectiveDao ?? Repository.instance.objective;
    _aiService = widget.aiService ?? AiService();
    _load();
    SetupGuide.instance.addListener(_onGuideStep);
    WidgetsBinding.instance.addObserver(this);
    PlanNotifications.instance.coachRequest.addListener(_onCoachRequest);
    TodayWidget.instance.openBlock.addListener(_onWidgetTap);
    // A notification or a widget tap that opened the app may have asked
    // already.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _onCoachRequest();
      _onWidgetTap();
      _showYesterdayRecap();
      _refreshMonths();
    });
    // Tick every 30 seconds to keep "now" metric and date fresh.
    _clockTimer = Timer.periodic(const Duration(seconds: 30), (_) {
      if (mounted) setState(() => _now = DateTime.now());
    });
  }

  @override
  void dispose() {
    SetupGuide.instance.removeListener(_onGuideStep);
    WidgetsBinding.instance.removeObserver(this);
    PlanNotifications.instance.coachRequest.removeListener(_onCoachRequest);
    TodayWidget.instance.openBlock.removeListener(_onWidgetTap);
    _highlightTimer?.cancel();
    _clockTimer.cancel();
    _promptCtrl.dispose();
    _adjustCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  // ── Data loading ───────────────────────────────────────────────────────────

  Future<void> _load() async {
    if (!_dayResolved) {
      // At 00:30 with usable hours until 01:00, today is still yesterday's
      // plan: the config says so (it also sets TimeUtils for the screen).
      final initial = _selectedDate;
      try {
        await _userConfigDao.getConfig();
      } catch (e) {
        debugPrint('TodayScreen._load: config failed: $e');
      }
      _dayResolved = true;
      // Unless a widget tap or the user picked a day meanwhile.
      if (mounted &&
          DateUtils.isSameDay(_selectedDate, initial) &&
          !DateUtils.isSameDay(_selectedDate, _today)) {
        setState(() => _selectedDate = _today);
      }
    }
    final date = _selectedDate;
    try {
      final plan = await _dayPlanDao.getPlanForDate(_selectedDate);
      final goalByMetric = await _loadGoalIndex();
      // A newer date change started its own load; drop this stale result.
      if (!DateUtils.isSameDay(date, _selectedDate)) return;
      if (mounted) {
        setState(() {
          _plan = plan;
          _loading = false;
          _doneBlocks = _doneIndicesOf(plan);
          _goalByMetric = goalByMetric;
          _animateNewTiles = false;
        });
        // Today with no plan yet: the past days are answered first.
        if (plan == null && _isViewingToday) _offerCatchUp();
      }
    } catch (e) {
      debugPrint('TodayScreen._load failed: $e');
      if (!DateUtils.isSameDay(date, _selectedDate)) return;
      if (mounted) {
        setState(() => _loading = false);
        _showError(context.l10n.planLoadError);
      }
    }
    _loadBusy(date);
  }

  /// Every indicator of every goal, keyed by the indicator's id. A failed
  /// read leaves the timeline without goal names, not without its plan.
  Future<Map<int, BlockGoal>> _loadGoalIndex() async {
    try {
      final index = <int, BlockGoal>{};
      for (final o in await _objectiveDao.getObjectives()) {
        for (final m in o.metrics) {
          final id = m.id;
          if (id != null) index[id] = (objective: o, metric: m);
        }
      }
      return index;
    } catch (e) {
      debugPrint('TodayScreen._loadGoalIndex failed: $e');
      return const {};
    }
  }

  /// The goal and indicator [block] belongs to, or null for a block with no
  /// `metricId` and for a free block.
  BlockGoal? _goalFor(DayBlock block) {
    final id = block.metricId;
    if (block.isFree || id == null) return null;
    return _goalByMetric[id];
  }

  /// [block]'s title, worked out when drawn so old plans read the same: the
  /// task it works on (its tree part, see GoalIndicators.taskTitle) in place
  /// of the counter's name, keeping the rep count ("3 × …"). Null keeps the
  /// saved text.
  String? _blockTitle(DayBlock block, BlockGoal? goal) {
    if (goal == null) return null;
    final title = GoalIndicators.blockTitle(block.description, goal.metric);
    return title == block.description ? null : title;
  }

  /// What goes after the goal's name under [block]: its indicator (the part
  /// right under the goal), when that isn't the task itself, and "behind"
  /// when the indicator is behind.
  String? _blockIndicator(BlockGoal? goal) {
    if (goal == null) return null;
    final i =
        GoalIndicators.forMetric(goal.objective, goal.metric, DateTime.now());
    if (i == null) return null;
    final own = i.title != GoalIndicators.taskTitle(goal.metric);
    final behind = i.isBehind ? context.l10n.behind : null;
    final parts = [if (own) i.title, if (behind != null) behind];
    return parts.isEmpty ? null : parts.join(' · ');
  }

  /// Loads [date]'s meetings for the timeline. busyBlocksFor makes no
  /// calendar calls (and returns nothing) while read sync is off.
  Future<void> _loadBusy(DateTime date) async {
    List<ExternalBusyBlock> busy;
    try {
      await CalendarSyncSettings.instance.load();
      busy = await CalendarSyncService.instance.busyBlocksFor(date);
    } catch (e) {
      debugPrint('TodayScreen._loadBusy failed: $e');
      busy = const [];
    }
    if (!DateUtils.isSameDay(date, _selectedDate) || !mounted) return;
    setState(() => _busy = busy);
  }

  /// Switches the viewed day (never before today) and reloads its plan.
  void _selectDate(DateTime date) {
    final today = _today;
    var day = DateUtils.dateOnly(date);
    if (day.isBefore(today)) day = today;
    if (DateUtils.isSameDay(day, _selectedDate)) return;
    setState(() {
      _selectedDate = day;
      _plan = null;
      _loading = true;
      _doneBlocks = {};
      _animateNewTiles = false;
      _busy = const [];
      _warningsDismissed = false;
      _reasoningExpanded = false;
    });
    _load();
  }

  Future<void> _pickDate() async {
    final today = _today;
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate.isBefore(today) ? today : _selectedDate,
      firstDate: today,
      lastDate: DateTime(today.year + 2, today.month, today.day),
      helpText: context.l10n.pickDay,
    );
    if (picked != null && mounted) _selectDate(picked);
  }

  /// Opens "Próximos meses"; a tapped day comes back as the viewed day.
  /// "Generate month" there may have replanned the viewed day, so it is
  /// loaded again either way.
  Future<void> _openUpcomingMonths() async {
    final picked = await Navigator.push<DateTime>(
      context,
      MaterialPageRoute(
        builder: (_) => UpcomingMonthsScreen(
          today: _now,
          selectedDate: _selectedDate,
          dayPlanDao: _dayPlanDao,
          annualEventDao: _annualEventDao,
          objectiveDao: _objectiveDao,
          userConfigDao: _userConfigDao,
        ),
      ),
    );
    if (!mounted) return;
    if (picked != null && !DateUtils.isSameDay(picked, _selectedDate)) {
      _selectDate(picked);
    } else {
      _load();
    }
  }

  /// FIX (cycle #25): "done" tracking used to be pure ephemeral UI state,
  /// always reset to `{}` here regardless of what was persisted -- see
  /// lib/db/README.md's note on DayBlock.isDone. Seeds `_doneBlocks` (a set
  /// of indices into `plan.blocks`, matching how the timeline renders them)
  /// from each loaded block's own persisted `isDone`.
  static Set<int> _doneIndicesOf(DayPlan? plan) {
    if (plan == null) return {};
    return {
      for (final entry in plan.blocks.asMap().entries)
        if (entry.value.isDone) entry.key,
    };
  }

  /// Tick writes, one after another in tap order, so a quick done→undo
  /// can't reach the database as undo→done.
  Future<void> _toggleWrites = Future.value();

  /// Persists a done-toggle: `DayPlanDao.setBlockDone` saves the block's
  /// state and, for today's indicator blocks, adds (removes) its reps in
  /// one transaction, so tomorrow's reps per day account for today's work.
  /// Fire-and-forget from the caller: the local `_doneBlocks` state is not
  /// reverted on failure, an error message is shown instead (see
  /// lib/screens/README.md).
  void _persistToggle(DayBlock block, bool done) {
    final blockId = block.id;
    if (blockId == null) return;
    _toggleWrites = _toggleWrites.then((_) async {
      final metricId = block.metricId;
      final watchGoal = done &&
          metricId != null &&
          block.reps != null &&
          DateUtils.isSameDay(_plan?.targetDate ?? _selectedDate, _today);
      final wasComplete = watchGoal ? await _goalCompleteFor(metricId) : null;
      try {
        await _dayPlanDao.setBlockDone(blockId, done);
      } catch (e) {
        debugPrint('TodayScreen._persistToggle failed: $e');
        if (mounted) _showError(context.l10n.blockStateSaveError);
        return;
      }
      // These reps took the goal's last indicator to 100%: a big moment.
      if (wasComplete == false && await _goalCompleteFor(metricId!) == true) {
        if (mounted) celebrate(context, burst: true);
      }
    });
  }

  /// [plan]'s blocks with the ones at [done] (indices) marked done, for
  /// saving: `savePlan` keeps each block's done state.
  static List<DayBlock> _withDone(DayPlan plan, Set<int> done) => [
        for (final (i, b) in plan.blocks.indexed)
          b.copyWith(isDone: done.contains(i)),
      ];

  /// The week template [plan] was generated with, if it still exists.
  Future<WeekTemplate?> _templateOf(DayPlan plan) async {
    final id = plan.templateId;
    if (id == null) return null;
    final templates = await _weekTemplateDao.getTemplates();
    return templates.where((t) => t.id == id).firstOrNull;
  }

  /// Whether every indicator of the goal that owns [metricId] is done, or
  /// null when that can't be read (no goal, or a load error).
  Future<bool?> _goalCompleteFor(int metricId) async {
    try {
      for (final o in await _objectiveDao.getObjectives()) {
        if (o.metrics.any((m) => m.id == metricId)) {
          return o.metrics.every((m) => m.isDone);
        }
      }
    } catch (e) {
      debugPrint('TodayScreen._goalCompleteFor failed: $e');
    }
    return null;
  }

  /// The current plan's done blocks, when it is today's plan -- their reps
  /// are already in the indicators' progress (see AiContextBuilder).
  List<DayBlock> _doneBlocksToday() {
    final plan = _plan;
    if (plan == null ||
        !_isViewingToday ||
        !DateUtils.isSameDay(plan.targetDate, _today)) {
      return const [];
    }
    return [
      for (final i in _doneBlocks)
        if (i < plan.blocks.length) plan.blocks[i],
    ];
  }

  // ── Morning catch-up ───────────────────────────────────────────────────────

  /// The catch-up being shown, so a second caller (the daily month refresh,
  /// a "Generate" tap) waits for the same answers instead of opening it
  /// again.
  Future<bool>? _catchUpRun;

  /// The plan day the catch-up last opened on its own, so a reload (e.g. on
  /// resume) doesn't open it again after the user closed it; "Generate"
  /// still opens it.
  DateTime? _catchUpOfferedFor;

  /// Opens the catch-up by itself, once per day, when today has no plan.
  void _offerCatchUp() {
    final today = _today;
    if (_catchUpOfferedFor != null &&
        DateUtils.isSameDay(_catchUpOfferedFor, today)) {
      return;
    }
    _catchUpOfferedFor = today;
    // Yesterday's recap comes after the answers, which it counts.
    _catchUp().then((done) {
      if (done) _showYesterdayRecap();
    });
  }

  /// The morning catch-up: the goal blocks of the past 3 plan days nobody
  /// answered (`DayPlanDao.getUnconfirmedPastBlocks`), each answered as
  /// done, partly done or skipped in [showCatchUpSheet]. True when nothing
  /// is left unanswered, so today's plan may be generated from the corrected
  /// progress and practice levels; false while some block still waits (the
  /// sheet was closed early).
  Future<bool> _catchUp() {
    return _catchUpRun ??= _runCatchUp().whenComplete(() => _catchUpRun = null);
  }

  Future<bool> _runCatchUp() async {
    // Ticks still being saved land first.
    await _toggleWrites;
    final Map<DateTime, List<DayBlock>> byDay;
    try {
      byDay = catchUpBlocks(await _dayPlanDao.getUnconfirmedPastBlocks());
    } catch (e) {
      // Can't read the past days: don't keep the user from planning.
      debugPrint('TodayScreen._catchUp failed: $e');
      return true;
    }
    if (byDay.isEmpty) return true;
    if (!mounted) return false;
    return showCatchUpSheet(context, byDay: byDay, dayPlanDao: _dayPlanDao);
  }

  // ── Generate ───────────────────────────────────────────────────────────────

  Future<void> _showGenerateSheet() async {
    // Today's plan is made only once every past block is answered.
    if (_isViewingToday && !await _catchUp()) return;
    if (!mounted) return;
    final UserConfig cfg;
    final List<WeekTemplate> templates;
    try {
      cfg = await _userConfigDao.getConfig();
      templates = await _weekTemplateDao.getTemplates();
    } catch (e) {
      debugPrint('TodayScreen._showGenerateSheet failed: $e');
      if (mounted) _showError(context.l10n.dataLoadError);
      return;
    }
    if (!mounted) return;
    final l = context.l10n;
    final usableMin = TimeUtils.usableMinutes(cfg);
    ActivationLevel selected = ActivationLevel.normal;
    final dow = _selectedDate.weekday - 1;
    WeekTemplate? template = ObjectiveDifficulty.templateForDay(templates, dow);
    final otherDay = _otherDay;

    // Cycle #43: "Semana tipo" and "Restricciones de hoy" sit behind a
    // one-way "Más opciones" button. If a restriction is still pending (e.g.
    // after a failed attempt), start expanded so it is never sent unseen.
    var showMore = _promptCtrl.text.trim().isNotEmpty;

    if (!mounted) return;
    await showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: AppColors.surface,
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
        builder: (ctx) => StatefulBuilder(
              builder: (ctx, setSheet) => Padding(
                padding: EdgeInsets.fromLTRB(
                    20, 16, 20, MediaQuery.of(ctx).viewInsets.bottom + 36),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Container(
                          width: 36,
                          height: 4,
                          decoration: BoxDecoration(
                            color: AppColors.outline,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Row(children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: AppColors.violet.withAlpha(30),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(Icons.auto_awesome,
                              color: AppColors.violet, size: 18),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                              otherDay == null
                                  ? l.generatePlanToday
                                  : l.generatePlanForDate(otherDay),
                              style: const TextStyle(
                                  fontSize: 17, fontWeight: FontWeight.w700)),
                        ),
                      ]),
                      const SizedBox(height: 24),
                      _sheetLabel(l.activationLevel),
                      const SizedBox(height: 8),
                      ActivationChips(
                        selected: selected,
                        onChanged: (level) => setSheet(() => selected = level),
                        usableMinutes: usableMin,
                      ),
                      if (!showMore) ...[
                        const SizedBox(height: 8),
                        TextButton(
                          onPressed: () => setSheet(() => showMore = true),
                          child: Text(l.moreOptions),
                        ),
                      ],
                      if (showMore && templates.isNotEmpty) ...[
                        const SizedBox(height: 20),
                        _sheetLabel(l.templatesTitle),
                        const SizedBox(height: 8),
                        DropdownButtonFormField<WeekTemplate?>(
                          initialValue: template,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: AppColors.surfaceHigh,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 12),
                          ),
                          items: [
                            DropdownMenuItem(
                                value: null, child: Text(l.noWeekTemplate)),
                            ...templates.map((t) => DropdownMenuItem(
                                value: t, child: Text(t.name))),
                          ],
                          onChanged: (t) => setSheet(() => template = t),
                        ),
                      ],
                      if (showMore) ...[
                        const SizedBox(height: 20),
                        _sheetLabel(otherDay == null
                            ? l.restrictionsToday
                            : l.restrictionsForDate(otherDay)),
                        const SizedBox(height: 8),
                        TextField(
                          controller: _promptCtrl,
                          maxLines: 2,
                          style: const TextStyle(fontSize: 14),
                          decoration: InputDecoration(
                            // Writing here hands the plan to the AI.
                            hintText: l.restrictionsHint,
                            filled: true,
                            fillColor: AppColors.surfaceHigh,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                            contentPadding: const EdgeInsets.all(14),
                          ),
                        ),
                      ],
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: FilledButton(
                          style: FilledButton.styleFrom(
                            backgroundColor: AppColors.violet,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14)),
                          ),
                          onPressed: () {
                            Navigator.pop(ctx);
                            _generate(selected, template);
                          },
                          child: Text('✨ ${l.generatePlan}',
                              style: const TextStyle(fontSize: 15)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ));
  }

  /// The setup guide reached its last step: show today (with no plan yet,
  /// on a first run), so the user creates it with "Generar plan de hoy".
  /// Nothing is generated without that tap.
  void _onGuideStep() {
    if (SetupGuide.instance.step != GuideStep.today || !mounted) return;
    setState(() => _now = DateTime.now());
    final today = _today;
    if (DateUtils.isSameDay(today, _selectedDate)) {
      _load();
    } else {
      _selectDate(today);
    }
  }

  Future<void> _generate(ActivationLevel level, WeekTemplate? template) async {
    // FIX (cycle #35): defense-in-depth re-entrancy guard -- see the matching
    // one on _adjust() below, which is the one actually reachable through a
    // gap in the UI's own disabling (the FAB and the empty-state "Generar mi
    // plan de hoy" button that call these two methods are already disabled
    // while `_generating`, so this one mostly guards against a future caller
    // that forgets to).
    if (_generating) return;
    // The day being planned, fixed now in case the user changes day meanwhile.
    final date = _selectedDate;
    // Today's plan is made from the corrected numbers: every past block is
    // answered first. _showGenerateSheet already waited for it, so this
    // normally finds nothing left; it guards any other caller.
    if (DateUtils.isSameDay(date, _today) && !await _catchUp()) return;
    if (!mounted || _generating) return;
    setState(() {
      _generating = true;
      _warningsDismissed = false;
    });
    // The AI writes its reasoning and descriptions in the app's language.
    final locale = Localizations.localeOf(context);
    final l = context.l10n;
    try {
      // Ticks still being saved land on the current blocks before the plan
      // replaces them, and their reps are in the objectives read below.
      await _toggleWrites;
      final cfg = await _userConfigDao.getConfig();
      final events = await _annualEventDao.getEvents();
      // Reps over 2 hours become more, shorter reps before planning.
      await _objectiveDao.splitLongReps();
      // Read now, after the catch-up (_showGenerateSheet waits for it): its
      // answers are in `current` and the practice levels, so the reps due
      // and rep minutes come from the corrected numbers.
      final objectives = await _objectiveDao.getObjectives();
      final recentPlans = await _dayPlanDao.getRecentPlans(limit: 7);
      final savedPrompt = _promptCtrl.text.trim();
      // Meetings in the user's calendars (none, with no calendar call,
      // while "Read my calendars" is off).
      await CalendarSyncSettings.instance.load();
      final busyBlocks = await CalendarSyncService.instance.busyBlocksFor(date);

      final ctx = AiContextBuilder.buildContext(
        date: date,
        activation: level,
        cfg: cfg,
        events: events,
        objectives: objectives,
        template: template,
        userPrompt: savedPrompt,
        recentPlans: recentPlans,
        doneBlocks: _doneBlocksToday(),
        locale: locale,
        busyBlocks: busyBlocks,
        sameDayAs: cfg.sameDayEveryDay
            ? await _dayPlanDao.getSameDayReference(date, template?.id)
            : null,
      );

      // The app builds the plan itself (no AI, no API key needed). Only
      // free-text instructions need the AI to read them.
      var plan = savedPrompt.isEmpty
          ? AiService.buildLocalPlan(ctx: ctx, cfg: cfg)
          : await _aiService.generatePlan(ctx: ctx, cfg: cfg);
      // AiService keeps today's done blocks in the new plan, marked done,
      // and savePlan() saves them done in the same transaction. The plan
      // remembers its template and instructions for "Adjust".
      plan = await _dayPlanDao.savePlan(plan.copyWith(
        templateId: template?.id,
        clearTemplateId: template?.id == null,
        userPrompt: savedPrompt,
      ));

      if (mounted && !DateUtils.isSameDay(date, _selectedDate)) {
        // Saved for its day; the screen now shows another one.
        setState(() => _generating = false);
        _promptCtrl.clear();
      } else if (mounted) {
        setState(() {
          _plan = plan;
          _generating = false;
          _doneBlocks = _doneIndicesOf(plan);
          _busy = busyBlocks;
          _reasoningExpanded = false;
          _planGeneration++;
          _animateNewTiles = true;
        });
        _promptCtrl.clear();
        _scrollToNow();
      }
    } catch (e) {
      if (mounted) {
        setState(() => _generating = false);
        _showError(AiService.describeError(e, l));
      }
    }
  }

  // ── Adjust ─────────────────────────────────────────────────────────────────

  Future<void> _adjust() async {
    // FIX (cycle #35): the FAB's "Ajustar plan" affordance is disabled
    // via `onPressed: _generating ? null : ...`, but TimelineBlock's
    // long-press quick-adjust menu ("Mover a más tarde" / "Saltar este
    // bloque", wired through onQuickAdjust in _buildTimeline below) calls
    // this method directly with no such gate -- long-pressing a different
    // block while a request was already in flight fired a second, overlapping
    // adjustPlan call whose response could silently clobber the first one's.
    if (_generating || _plan == null || _adjustCtrl.text.trim().isEmpty) {
      return;
    }
    setState(() {
      _generating = true;
      _adjusting = true;
    });
    // The AI writes its reasoning and descriptions in the app's language.
    final locale = Localizations.localeOf(context);
    final l = context.l10n;
    try {
      // Ticks still being saved land before the plan is replaced.
      await _toggleWrites;
      // With the done state the screen shows (a block loaded done may have
      // been unticked since).
      final current = _plan!.copyWith(blocks: _withDone(_plan!, _doneBlocks));
      final cfg = await _userConfigDao.getConfig();
      final events = await _annualEventDao.getEvents();
      // Reps over 2 hours become more, shorter reps before planning.
      await _objectiveDao.splitLongReps();
      final objectives = await _objectiveDao.getObjectives();
      final recentPlans = await _dayPlanDao.getRecentPlans(limit: 7);
      // The template and instructions this plan was made with (stored on
      // it, so they survive a restart and belong to this day only).
      final template = await _templateOf(current);
      // Meetings in the user's calendars, as in _generate: the AI is told
      // about them and AiService moves or drops any block it puts on one.
      await CalendarSyncSettings.instance.load();
      final busyBlocks =
          await CalendarSyncService.instance.busyBlocksFor(current.targetDate);

      final ctx = AiContextBuilder.buildContext(
        date: current.targetDate,
        activation: current.activationLevel,
        cfg: cfg,
        events: events,
        objectives: objectives,
        template: template,
        userPrompt: current.userPrompt,
        recentPlans: recentPlans,
        doneBlocks: _doneBlocksToday(),
        locale: locale,
        busyBlocks: busyBlocks,
        sameDayAs: cfg.sameDayEveryDay
            ? await _dayPlanDao.getSameDayReference(
                current.targetDate, template?.id)
            : null,
      );

      var plan = await _aiService.adjustPlan(
        plan: current,
        userRequest: _adjustCtrl.text.trim(),
        ctx: ctx,
        cfg: cfg,
      );

      // AiService puts today's done blocks back exactly as they were,
      // marked done (see `done_blocks` in AiService), whatever the AI
      // answered; savePlan() keeps them done in the same transaction, so a
      // tick whose reps are counted is never lost.
      plan = await _dayPlanDao.savePlan(plan.copyWith(
        templateId: current.templateId,
        clearTemplateId: current.templateId == null,
        userPrompt: current.userPrompt,
      ));

      if (mounted) {
        setState(() {
          _plan = plan;
          _generating = false;
          _adjusting = false;
          _doneBlocks = _doneIndicesOf(plan);
          _animateNewTiles = true;
        });
        _adjustCtrl.clear();
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _generating = false;
          _adjusting = false;
        });
        _showError(AiService.describeError(e, l));
      }
    }
  }

  // ── Move to later ──────────────────────────────────────────────────────────

  /// Moves the block at [index] later and replans the rest of the day with
  /// the app's rules ([AiService.moveLater]): no AI call, no API key.
  /// Saving reschedules the plan's notifications.
  Future<void> _moveLater(int index) async {
    final plan = _plan;
    if (_generating || plan == null || index >= plan.blocks.length) return;
    setState(() {
      _generating = true;
      _warningsDismissed = false;
    });
    final locale = Localizations.localeOf(context);
    try {
      // Ticks still being saved land before the plan is replaced.
      await _toggleWrites;
      final cfg = await _userConfigDao.getConfig();
      // On another day "now" is its start: nothing there is over yet.
      final now = DateUtils.isSameDay(
              plan.targetDate, TimeUtils.planDay(DateTime.now()))
          ? TimeOfDay.now()
          : const TimeOfDay(hour: 0, minute: 0);
      var moved = AiService.moveLater(
        // With the done state the screen shows (a block loaded done may
        // have been unticked since).
        plan: plan.copyWith(blocks: _withDone(plan, _doneBlocks)),
        blockIndex: index,
        now: now,
        cfg: cfg,
        doneIndices: _doneBlocks,
        locale: locale,
      );
      // Done blocks come back marked done and savePlan() keeps them so, in
      // the same transaction; the plan keeps its template and instructions.
      moved = await _dayPlanDao.savePlan(moved.copyWith(
        templateId: plan.templateId,
        clearTemplateId: plan.templateId == null,
        userPrompt: plan.userPrompt,
      ));
      if (mounted && DateUtils.isSameDay(moved.targetDate, _selectedDate)) {
        setState(() {
          _plan = moved;
          _doneBlocks = _doneIndicesOf(moved);
          _animateNewTiles = true;
        });
      }
    } catch (e) {
      debugPrint('TodayScreen._moveLater failed: $e');
      if (mounted) _showError(context.l10n.blockStateSaveError);
    } finally {
      if (mounted) setState(() => _generating = false);
    }
  }

  // ── Coach notifications ────────────────────────────────────────────────────

  /// A "Done" pressed on a coach notification in the background changed the
  /// database: show it when the app comes back.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && !_generating) _load();
    if (state == AppLifecycleState.resumed) {
      _showYesterdayRecap();
      _refreshMonths();
    }
  }

  bool _refreshingMonths = false;

  /// The first time the app opens each day, months made with "Generate
  /// month" are planned again from today's real progress (see
  /// MonthPlanner.refreshDaily); the viewed day is loaded again if so.
  Future<void> _refreshMonths() async {
    if (_refreshingMonths) return;
    _refreshingMonths = true;
    try {
      // Ticks still being saved count as progress first.
      await _toggleWrites;
      final planner = MonthPlanner(
        dayPlanDao: _dayPlanDao,
        userConfigDao: _userConfigDao,
        weekTemplateDao: _weekTemplateDao,
        annualEventDao: _annualEventDao,
        objectiveDao: _objectiveDao,
      );
      // The refresh replans today: past blocks are answered first, so it
      // plans from the corrected progress. Not finished: it waits for the
      // next resume.
      if (await planner.refreshDue() && !await _catchUp()) return;
      if (!mounted) return;
      final changed =
          await planner.refreshDaily(locale: Localizations.localeOf(context));
      if (changed && mounted && !_generating) _load();
    } catch (e) {
      debugPrint('TodayScreen._refreshMonths failed: $e');
    } finally {
      _refreshingMonths = false;
    }
  }

  // ── Yesterday's recap ──────────────────────────────────────────────────────

  bool _recapShowing = false;

  /// The first time the app opens each day, once the morning catch-up is
  /// done: what yesterday's work did for each goal (see YesterdayRecap),
  /// counting the catch-up answers. Nothing when yesterday moved no goal.
  Future<void> _showYesterdayRecap() async {
    if (_recapShowing) return;
    _recapShowing = true;
    try {
      // Yesterday's plan only once today's has begun (past midnight it may
      // still be going on).
      final today = TimeUtils.planDay(DateTime.now());
      final List<RecapItem> items;
      try {
        // Not before the catch-up: while it is open or some past block is
        // still unanswered, the recap waits (not marked seen) and the
        // finished catch-up (_offerCatchUp) or the next resume shows it.
        if (_catchUpRun != null) return;
        if (catchUpBlocks(await _dayPlanDao.getUnconfirmedPastBlocks())
            .isNotEmpty) {
          return;
        }
        if (!await YesterdayRecap.firstOpenToday(today)) return;
        items = YesterdayRecap.build(
          yesterdayPlan: await _dayPlanDao
              .getPlanForDate(today.subtract(const Duration(days: 1))),
          objectives: await _objectiveDao.getObjectives(),
          today: today,
        );
      } catch (e) {
        debugPrint('TodayScreen._showYesterdayRecap failed: $e');
        return;
      }
      if (items.isEmpty || !mounted) return;
      final l = context.l10n;
      String n(double v) => NumberFormat.decimalPattern(context.dateLocale)
          .format(double.parse(v.toStringAsFixed(1)));
      await showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          backgroundColor: AppColors.surface,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: Text(l.recapTitle),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.recapIntro,
                    style: TextStyle(color: AppColors.onSurface)),
                for (final i in items) ...[
                  const SizedBox(height: 14),
                  GoalNameBox(
                    color: i.goalColor,
                    base: AppColors.surface,
                    child: Row(children: [
                      GoalDot(color: i.goalColor),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(i.name,
                            style:
                                const TextStyle(fontWeight: FontWeight.w600)),
                      ),
                    ]),
                  ),
                  const SizedBox(height: 2),
                  CountUp(
                    builder: (_, t) => Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          i.before == null
                              ? l.recapReps('+${n(i.done * t)} ${i.unit}',
                                  '${n(i.now * t)} / ${n(i.target)} ${i.unit}')
                              : l.recapValue(
                                  '${n(i.before!)} → ${n(i.now * t)} ${i.unit}',
                                  '${n(i.target)} ${i.unit}'),
                          style: TextStyle(color: AppColors.onSurface),
                        ),
                        Text(
                            i.before == null
                                ? l.recapCloserIndicator(n(i.closerPct * t))
                                : l.recapCloser(n(i.closerPct * t)),
                            style: TextStyle(
                                color: AppColors.success,
                                fontWeight: FontWeight.w600)),
                        if (i.goalName != null &&
                            n(i.goalBeforePct!) != n(i.goalNowPct!))
                          Padding(
                            padding: const EdgeInsets.only(top: 2),
                            child: Text(
                              l.recapGoalChange(
                                  i.goalName!,
                                  n(i.goalBeforePct!),
                                  n(i.goalBeforePct! +
                                      (i.goalNowPct! - i.goalBeforePct!) * t)),
                              style: TextStyle(color: AppColors.onSurface),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
          actions: [
            FilledButton(
              style: FilledButton.styleFrom(
                  minimumSize: compactButtonSize,
                  backgroundColor: AppColors.violet),
              onPressed: () => Navigator.pop(ctx),
              child: Text(l.recapContinue),
            ),
          ],
        ),
      );
    } finally {
      _recapShowing = false;
    }
  }

  /// A coach notification's "Move to later" (or a tap on "still on it?")
  /// shows that day and moves the block later with the app's rules; its
  /// "Done" just shows the block done.
  Future<void> _onCoachRequest() async {
    final req = PlanNotifications.instance.coachRequest.value;
    if (!mounted || req == null || req.handled) return;
    req.handled = true;
    if (!DateUtils.isSameDay(req.day, _selectedDate)) _selectDate(req.day);
    // Past days can't be shown; a block there has nothing left to move.
    if (!DateUtils.isSameDay(req.day, _selectedDate)) return;
    // Wait for a plan change already running (it saves the plan).
    while (_generating && mounted) {
      await Future<void>.delayed(const Duration(milliseconds: 200));
    }
    await _load();
    if (!mounted || req.action != CoachAction.moveLater) return;
    final plan = _plan;
    if (plan == null || !DateUtils.isSameDay(plan.targetDate, req.day)) return;
    final index = plan.blocks.indexWhere((b) => b.id == req.blockId);
    if (index < 0 || _doneBlocks.contains(index)) return;
    await _moveLater(index);
  }

  // ── Home-screen widget ─────────────────────────────────────────────────────

  /// Plan index of the block a widget tap opened, outlined for a moment.
  int? _highlightIndex;
  Timer? _highlightTimer;

  /// A block tapped on the Today home-screen widget: shows its day, scrolls
  /// to the block and outlines it for 2 seconds.
  Future<void> _onWidgetTap() async {
    final req = TodayWidget.instance.openBlock.value;
    if (!mounted || req == null || req.handled) return;
    req.handled = true;
    if (!DateUtils.isSameDay(req.day, _selectedDate)) _selectDate(req.day);
    if (!DateUtils.isSameDay(req.day, _selectedDate)) return;
    while (_generating && mounted) {
      await Future<void>.delayed(const Duration(milliseconds: 200));
    }
    await _load();
    final plan = _plan;
    if (!mounted || plan == null) return;
    final index = plan.blocks.indexWhere((b) => b.id == req.blockId);
    if (index < 0) return;
    _highlightTimer?.cancel();
    setState(() => _highlightIndex = index);
    _highlightTimer = Timer(const Duration(seconds: 2), () {
      if (mounted) setState(() => _highlightIndex = null);
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final layout = _timelineLayout;
      if (layout == null || !_scrollCtrl.hasClients) return;
      final item = layout.items.indexWhere((i) => i.index == index);
      if (item < 0) return;
      final reduceMotion =
          MediaQuery.maybeDisableAnimationsOf(context) ?? false;
      final offset = layout.tops[item]
          .clamp(0.0, _scrollCtrl.position.maxScrollExtent)
          .toDouble();
      if (reduceMotion) {
        _scrollCtrl.jumpTo(offset);
      } else {
        _scrollCtrl.animateTo(offset,
            duration: const Duration(milliseconds: 600),
            curve: Curves.easeOutCubic);
      }
    });
  }

  // ── Helpers ────────────────────────────────────────────────────────────────

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg),
      backgroundColor: const Color(0xFFE53E3E),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ));
  }

  void _showInfo(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ));
  }

  Future<void> _confirmStartOver() async {
    final l = context.l10n;
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(l.startOverTitle),
        content:
            Text(l.startOverBody, style: TextStyle(color: AppColors.onSurface)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
                minimumSize: compactButtonSize,
                backgroundColor: AppColors.violet),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l.confirm),
          ),
        ],
      ),
    );
    if (confirm == true) _showGenerateSheet();
  }

  void _scrollToNow() {
    // A future day has no "now" to scroll to; stay at the top.
    if (!_isViewingToday) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollCtrl.hasClients) {
        _scrollCtrl.animateTo(
          _nowScrollOffset(),
          duration: const Duration(milliseconds: 600),
          curve: Curves.easeOutCubic,
        );
      }
    });
  }

  double _nowScrollOffset() {
    if (_plan == null || _plan!.blocks.isEmpty) return 0;
    final nowMin = _nowMin;
    // Scroll to the start of the block in progress rather than to the "now"
    // line itself -- landing on the now line left the top of the current
    // block (and its title) scrolled out of view.
    var targetMin = nowMin;
    for (final b in _plan!.blocks) {
      final start = _minuteOf(b.start);
      final end = _minuteOf(b.end);
      if (start <= nowMin && nowMin < end) {
        targetMin = start;
        break;
      }
    }
    final layout = _timelineLayout;
    if (layout == null) return 0;
    // The timeline is the first thing in the list.
    // A meeting before the first block makes the timeline start earlier.
    return layout.y(targetMin.clamp(layout.firstMinute, 2 * 24 * 60));
  }

  Widget _sheetLabel(String text) => Text(text,
      style: TextStyle(
          fontSize: 12, color: AppColors.onSurface.withValues(alpha: 0.75)));

  // ── Progress summary ───────────────────────────────────────────────────────

  (int done, int total, int remainingMin) _progressSummary() {
    if (_plan == null) return (0, 0, 0);
    final blocks = _plan!.blocks.where((b) => !b.isFree).toList();
    final total = blocks.length;
    final done = _doneBlocks.length;
    // On a future day nothing has passed yet, so every block remains.
    final nowMin = _isViewingToday ? _nowMin : 0;
    final remaining = blocks
        .where((b) => !_doneBlocks.contains(_plan!.blocks.indexOf(b)))
        .where((b) => _minuteOf(b.end) > nowMin)
        .fold(0, (sum, b) => sum + b.durationMinutes);
    return (done, total, remaining);
  }

  // ── Build ──────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: _buildAppBar(),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _plan == null
              ? _buildEmptyState()
              : _buildPlanView(),
      floatingActionButton: _plan != null ? _buildFAB() : null,
    );
  }

  AppBar _buildAppBar() {
    final l = context.l10n;
    final dateLocale = context.dateLocale;
    return AppBar(
      backgroundColor: AppColors.bg,
      elevation: 0,
      // Tapping the date opens the day picker (today onwards).
      title: InkWell(
        onTap: _pickDate,
        borderRadius: BorderRadius.circular(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              DateFormat.EEEE(dateLocale).format(_selectedDate),
              style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5),
            ),
            Row(mainAxisSize: MainAxisSize.min, children: [
              Text(
                DateFormat.yMMMMd(dateLocale).format(_selectedDate),
                style: TextStyle(
                    fontSize: 12,
                    color: AppColors.onSurface.withValues(alpha: 0.75)),
              ),
              const SizedBox(width: 4),
              Icon(Icons.calendar_today,
                  size: 12, color: AppColors.onSurface.withValues(alpha: 0.75)),
            ]),
          ],
        ),
      ),
      // Cycle #43: no app-bar generate button and a display-only badge. The
      // empty-state button is the one way to generate a first plan, and
      // FAB -> "Empezar de cero" (which confirms) the one way to replace it.
      actions: [
        if (_plan != null) _buildActivationBadge(),
        if (!_isViewingToday)
          TextButton(
            onPressed: () => _selectDate(_today),
            child: Text(l.navToday),
          ),
        if (!_isViewingToday)
          IconButton(
            tooltip: l.previousDay,
            visualDensity: VisualDensity.compact,
            icon: const Icon(Icons.chevron_left),
            onPressed: () => _selectDate(DateTime(_selectedDate.year,
                _selectedDate.month, _selectedDate.day - 1)),
          ),
        IconButton(
          tooltip: l.nextDay,
          visualDensity: VisualDensity.compact,
          icon: const Icon(Icons.chevron_right),
          onPressed: () => _selectDate(DateTime(
              _selectedDate.year, _selectedDate.month, _selectedDate.day + 1)),
        ),
        IconButton(
          tooltip: l.upcomingTitle,
          visualDensity: VisualDensity.compact,
          icon: const Icon(Icons.calendar_month),
          onPressed: _openUpcomingMonths,
        ),
        const SizedBox(width: 4),
      ],
    );
  }

  Widget _buildActivationBadge() {
    final level = _plan!.activationLevel;
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: AppColors.violet.withAlpha(25),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.violet.withAlpha(60), width: 1),
        ),
        child: Text(level.localized(context.l10n),
            style: TextStyle(
                fontSize: 11,
                color: AppColors.violet,
                fontWeight: FontWeight.w600)),
      ),
    );
  }

  // ── Empty state ────────────────────────────────────────────────────────────

  Widget _buildEmptyState() {
    final l = context.l10n;
    final otherDay = _otherDay;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: AppColors.violet.withAlpha(20),
                shape: BoxShape.circle,
              ),
              child: const Center(
                child: Text('📅', style: TextStyle(fontSize: 36)),
              ),
            ),
            const SizedBox(height: 20),
            if (_isViewingToday)
              Text(
                DateFormat('HH:mm').format(_now),
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.w800,
                  color: AppColors.onSurface.withValues(alpha: 0.4),
                  letterSpacing: -2,
                ),
              ),
            const SizedBox(height: 8),
            Text(otherDay == null ? l.noPlanToday : l.noPlanForDate(otherDay),
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.onSurface)),
            const SizedBox(height: 8),
            Text(l.noPlanHint,
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 14,
                    color: AppColors.onSurface.withValues(alpha: 0.75))),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.violet,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                ),
                onPressed: _generating ? null : _showGenerateSheet,
                icon: _generating
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                            strokeWidth: 2, color: Colors.white))
                    : const Icon(Icons.auto_awesome),
                label: Text(
                    _generating
                        ? l.generating
                        : otherDay == null
                            ? l.generateMyPlanToday
                            : l.generateMyPlanForDate(otherDay),
                    style: const TextStyle(fontSize: 15)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Plan view ──────────────────────────────────────────────────────────────

  Widget _buildPlanView() {
    return Column(
      children: [
        _buildProgressHeader(),
        // The schedule first; notes and explanations below it.
        Expanded(
          child: ListView(
            controller: _scrollCtrl,
            padding: const EdgeInsets.only(bottom: 120),
            children: [
              if (_hasStaleBlocks) _buildStalePlanCard(),
              _buildTimeline(),
              if (_plan!.breakdown?.unplaced.isNotEmpty ?? false)
                _buildUnplacedCard(),
              if (_plan!.warnings.isNotEmpty && !_warningsDismissed)
                _buildWarningsBanner(),
              if (_plan!.breakdown != null)
                PlanBreakdownCard(
                  breakdown: _plan!.breakdown!,
                  initiallyExpanded: false,
                ),
              _buildReasoningCard(),
            ],
          ),
        ),
      ],
    );
  }

  // ── Progress header ────────────────────────────────────────────────────────

  Widget _buildProgressHeader() {
    final l = context.l10n;
    final (done, total, remainingMin) = _progressSummary();
    final pct = total == 0 ? 0.0 : done / total;
    final remainingHours = remainingMin ~/ 60;
    final remainingMins = remainingMin % 60;
    final remainingStr = l.timeRemaining(remainingHours > 0
        ? '${remainingHours}h ${remainingMins}min'
        : '${remainingMins}min');

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
      decoration: BoxDecoration(
        color: AppColors.bg,
        border:
            Border(bottom: BorderSide(color: AppColors.surfaceHigh, width: 1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Cycle #57: singular for a one-block plan ("1 de 1 bloque").
              Text(l.blocksDone(total, done),
                  style: TextStyle(
                      fontSize: 12,
                      color: AppColors.onSurface.withValues(alpha: 0.75))),
              Text(remainingStr,
                  style: TextStyle(
                      fontSize: 12,
                      color: AppColors.onSurface.withValues(alpha: 0.75))),
            ],
          ),
          const SizedBox(height: 6),
          AnimatedProgressBar(
            value: pct,
            minHeight: 4,
            backgroundColor: AppColors.surfaceHigh,
            color: AppColors.violet,
          ),
        ],
      ),
    );
  }

  // ── Reps with no time today ───────────────────────────────────────────────

  bool _addingUnplaced = false;

  /// "No caben hoy": one row per indicator whose reps didn't fit, each with
  /// an "Añadir" button that puts them at the end of the schedule anyway.
  Widget _buildUnplacedCard() {
    final l = context.l10n;
    final unplaced = _plan!.breakdown!.unplaced;
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      padding: const EdgeInsets.fromLTRB(16, 12, 8, 6),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l.doesNotFitToday,
              style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColors.onBg)),
          const SizedBox(height: 4),
          for (final u in unplaced)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: _unplacedRow(l, u),
            ),
        ],
      ),
    );
  }

  Widget _unplacedRow(dynamic l, UnplacedReps u) {
    final goal = _goalByMetric[u.metricId];
    final row = Row(children: [
      // The goal's color, so each leftover names its goal at a glance.
      if (goal != null) ...[
        GoalDot(color: goal.objective.color),
        const SizedBox(width: 8),
      ],
      Expanded(
        child: Text(
            '${goal == null ? u.name : GoalIndicators.taskTitle(goal.metric)}'
            ' · ${formatDecimal(u.reps)}',
            style: TextStyle(fontSize: 13, color: AppColors.onSurface)),
      ),
      TextButton(
        onPressed: _addingUnplaced ? null : () => _addUnplaced(u),
        child: Text(l.add),
      ),
    ]);
    if (goal == null) return row;
    return GoalNameBox(
      color: goal.objective.color,
      base: AppColors.surface,
      child: row,
    );
  }

  /// Puts [u]'s reps in one block right after the last block of the plan,
  /// ignoring the usable hours and every other limit, and saves the plan.
  Future<void> _addUnplaced(UnplacedReps u) async {
    final plan = _plan;
    if (plan == null || _addingUnplaced) return;
    setState(() => _addingUnplaced = true);
    try {
      // Ticks still being saved land before the plan is replaced.
      await _toggleWrites;
      // Each block with the done state the screen shows.
      final blocks = _withDone(plan, _doneBlocks);
      final start = blocks.isEmpty
          ? _nowMin
          : blocks.map((b) => _minuteOf(b.end)).reduce((a, b) => a > b ? a : b);
      // TimeOfDay has no 24:00: a block can end at 23:59 at the latest, or
      // at the end of usable hours that run past midnight.
      final last = TimeUtils.nextDayUntil < 0
          ? 24 * 60 - 1
          : 24 * 60 + TimeUtils.nextDayUntil;
      final end = (start + u.minutes).clamp(0, last);
      final whole = u.reps == u.reps.roundToDouble();
      blocks.add(DayBlock(
        start: _timeOf(start.clamp(0, last)),
        end: _timeOf(end),
        action: u.action,
        description: whole
            ? '${formatDecimal(u.reps)} × ${u.label}'
            : '${u.label} · ${formatDecimal(u.reps)}',
        priority: 1,
        origin: 'indicator',
        metricId: u.metricId,
        reps: u.reps,
      ));
      // savePlan() keeps the done blocks done, in the same transaction.
      final saved = await _dayPlanDao.savePlan(DayPlan(
        id: plan.id,
        targetDate: plan.targetDate,
        activationLevel: plan.activationLevel,
        contextSwitches: plan.contextSwitches,
        aiReasoning: plan.aiReasoning,
        warnings: plan.warnings,
        blocks: blocks,
        breakdown: plan.breakdown!.withUnplaced([
          for (final x in plan.breakdown!.unplaced)
            if (x.metricId != u.metricId) x,
        ]),
        templateId: plan.templateId,
        userPrompt: plan.userPrompt,
      ));
      if (mounted) {
        setState(() {
          _plan = saved;
          _doneBlocks = _doneIndicesOf(saved);
          _animateNewTiles = true;
        });
      }
    } catch (e) {
      debugPrint('TodayScreen._addUnplaced failed: $e');
      if (mounted) _showError(context.l10n.addError);
    } finally {
      if (mounted) setState(() => _addingUnplaced = false);
    }
  }

  // ── Plan made for goals that are gone ──────────────────────────────────────

  /// True when a block still to do belongs to an indicator that no longer
  /// exists (its goal was deleted or remade after the plan was made). Such
  /// blocks can't name their goal, and they are work for the old goals.
  bool get _hasStaleBlocks => _plan!.blocks.any((b) =>
      !b.isFree &&
      !b.isDone &&
      b.metricId != null &&
      !_goalByMetric.containsKey(b.metricId));

  Widget _buildStalePlanCard() {
    final l = context.l10n;
    final cs = Theme.of(context).colorScheme;
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      padding: const EdgeInsets.fromLTRB(14, 12, 8, 4),
      decoration: BoxDecoration(
        color: cs.secondaryContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(Icons.update, size: 18, color: cs.onSecondaryContainer),
            const SizedBox(width: 8),
            Expanded(
              child: Text(l.planGoalsChanged,
                  style:
                      TextStyle(fontSize: 13, color: cs.onSecondaryContainer)),
            ),
          ]),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: _generating ? null : _showGenerateSheet,
              child: Text(l.planGoalsChangedRemake),
            ),
          ),
        ],
      ),
    );
  }

  // ── Warnings banner ────────────────────────────────────────────────────────

  Widget _buildWarningsBanner() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      decoration: BoxDecoration(
        color: const Color(0xFFE53E3E).withAlpha(15),
        borderRadius: BorderRadius.circular(12),
        border:
            Border.all(color: const Color(0xFFE53E3E).withAlpha(60), width: 1),
      ),
      child: Column(
        children: [
          ..._plan!.warnings.map((w) => Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                child: Row(children: [
                  Icon(Icons.warning_amber_rounded,
                      size: 16, color: AppColors.error),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(w,
                        style: TextStyle(fontSize: 12, color: AppColors.error)),
                  ),
                ]),
              )),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () => setState(() => _warningsDismissed = true),
              child: Text(context.l10n.discard,
                  style: TextStyle(fontSize: 11, color: AppColors.error)),
            ),
          ),
        ],
      ),
    );
  }

  // ── Timeline ───────────────────────────────────────────────────────────────

  static const double _kAxisWidth = 52.0;

  // Last layout _buildTimeline computed, reused by _nowScrollOffset (which
  // runs post-frame, after the timeline has been laid out).
  _TimelineLayout? _timelineLayout;

  /// The timeline's tiles in time order: the plan's blocks (keeping their
  /// plan index, for the done state) and the day's calendar meetings. A
  /// free block is shown only around the meetings it overlaps, so a meeting
  /// takes that time in the timeline instead of stacking below it.
  List<_TimelineItem> _timelineItems() {
    final busy = _busy;
    final items = <_TimelineItem>[];
    final blocks = _plan!.blocks;
    for (var i = 0; i < blocks.length; i++) {
      final b = blocks[i];
      final start = _minuteOf(b.start);
      final end = _minuteOf(b.end);
      final hits = b.isFree
          ? busy.where((e) => e.startMinute < end && e.endMinute > start)
          : const <ExternalBusyBlock>[];
      if (hits.isEmpty) {
        items.add(_TimelineItem.plan(i, b, start, end));
        continue;
      }
      var cursor = start;
      for (final e in hits) {
        if (e.startMinute > cursor) {
          items.add(_TimelineItem.plan(
              i, _freePiece(b, cursor, e.startMinute), cursor, e.startMinute));
        }
        if (e.endMinute > cursor) cursor = e.endMinute;
      }
      if (end > cursor) {
        items.add(
            _TimelineItem.plan(i, _freePiece(b, cursor, end), cursor, end));
      }
    }
    for (final e in busy) {
      if (e.endMinute > e.startMinute) {
        items.add(_TimelineItem.meeting(e));
      }
    }
    // Stable by start, so plan blocks keep their order and a meeting that
    // starts with a block comes after it.
    final ordered = items.asMap().entries.toList()
      ..sort((a, b) {
        final c = a.value.start.compareTo(b.value.start);
        return c != 0 ? c : a.key.compareTo(b.key);
      });
    return [for (final e in ordered) e.value];
  }

  /// One key per timeline tile, the same for the same block before and after
  /// a replan: what the block is (free time, or its action, description and
  /// indicator; a meeting's calendar, title and start) plus how many tiles
  /// before it had that identity, under the current [_planGeneration].
  List<Key> _timelineKeys(List<_TimelineItem> items) {
    final seen = <String, int>{};
    final keys = <Key>[];
    for (final item in items) {
      final b = item.block;
      final m = item.meeting;
      final id = b != null
          ? (b.isFree
              ? 'free'
              : 'b|${b.action.name}|${b.description}|${b.metricId}')
          : 'm|${m!.calendarId}|${m.title}|${m.start}';
      final n = seen[id] ?? 0;
      seen[id] = n + 1;
      keys.add(ValueKey('$_planGeneration|$id#$n'));
    }
    return keys;
  }

  /// Minutes of the plan's day: past 1440 after midnight when the usable
  /// hours run past it, so those blocks come last.
  static int _minuteOf(TimeOfDay t) => TimeUtils.planMinute(t);

  static TimeOfDay _timeOf(int minute) {
    final m = minute % (24 * 60);
    return TimeOfDay(hour: m ~/ 60, minute: m % 60);
  }

  static DayBlock _freePiece(DayBlock b, int start, int end) => DayBlock(
        id: b.id,
        planId: b.planId,
        start: _timeOf(start),
        end: _timeOf(end),
        action: b.action,
        description: b.description,
        priority: b.priority,
        origin: b.origin,
        isFree: b.isFree,
        isDone: b.isDone,
        metricId: b.metricId,
        reps: b.reps,
      );

  Widget _buildTimeline() {
    if (_plan == null || _plan!.blocks.isEmpty) return const SizedBox();
    final items = _timelineItems();
    final firstMin = items.map((i) => i.start).reduce((a, b) => a < b ? a : b);
    final lastMin = items.map((i) => i.end).reduce((a, b) => a > b ? a : b);

    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 16, 16, 0),
      child: LayoutBuilder(builder: (context, constraints) {
        // Each tile is as tall as its duration, or taller when its full
        // title needs more room -- see TimelineBlock.heightFor and
        // ExternalEventBlock.heightFor.
        final tileWidth = constraints.maxWidth - _kAxisWidth;
        final layout = _TimelineLayout(
            items,
            items.map((item) {
              final block = item.block;
              final durationHeight =
                  (item.end - item.start) * _TimelineLayout.minuteHeight;
              if (block == null) {
                return ExternalEventBlock.heightFor(
                  context,
                  durationHeight: durationHeight,
                );
              }
              final goal = _goalFor(block);
              return TimelineBlock.heightFor(
                context,
                block,
                width: tileWidth,
                durationHeight: durationHeight,
                goalName: goal?.objective.name,
                indicatorName: _blockIndicator(goal),
                title: _blockTitle(block, goal),
              );
            }).toList());
        _timelineLayout = layout;
        final totalHeight = layout.totalHeight;

        final nowMin = _nowMin;
        final nowOffset = layout.y(nowMin).clamp(0.0, totalHeight);
        final showNow =
            _isViewingToday && nowMin >= firstMin && nowMin <= lastMin;

        // Tiles keep their key across a move-later or adjust (savePlan gives
        // blocks new ids, so the key is what the block is, not its id), and
        // AnimatedPositioned slides them to their new place. A new
        // _planGeneration makes every key new, so the whole plan enters.
        final reduceMotion =
            MediaQuery.maybeDisableAnimationsOf(context) ?? false;
        final moveDuration =
            reduceMotion ? Duration.zero : kTimelineMoveDuration;
        final keys = _timelineKeys(items);

        return SizedBox(
          height: totalHeight + 40,
          child: Stack(
            // The first hour label sits 8px above its grid line (top - 8 in
            // _buildHourGrid), so when the plan starts on the hour it lands
            // at a negative offset; the default hardEdge clip used to cut it
            // off. The 16px top padding above leaves room for it.
            clipBehavior: Clip.none,
            children: [
              // ── Hour labels + grid lines ────────────────────────────
              ..._buildHourGrid(firstMin, lastMin, layout),

              // ── Block tiles and calendar meetings ───────────────────
              ...items.asMap().entries.map((entry) {
                final item = entry.value;
                final height = layout.heights[entry.key];
                final top = layout.tops[entry.key];
                Widget place(Widget tile) => AnimatedPositioned(
                      key: keys[entry.key],
                      duration: moveDuration,
                      curve: Curves.easeInOutCubic,
                      left: _kAxisWidth,
                      top: top,
                      right: 0,
                      height: height,
                      child: TimelineEntrance(
                        play: _animateNewTiles,
                        order: entry.key,
                        child: tile,
                      ),
                    );
                final meeting = item.meeting;
                if (meeting != null) {
                  return place(
                      ExternalEventBlock(event: meeting, height: height));
                }
                // A free block cut around a meeting shows just that piece;
                // every other block is the plan's own.
                final idx = item.index!;
                final block = item.block!;
                final goal = _goalFor(block);

                // The block a widget tap opened is outlined for a moment.
                Widget outlined(Widget tile) => idx != _highlightIndex
                    ? tile
                    : DecoratedBox(
                        position: DecorationPosition.foreground,
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.violet, width: 2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: tile,
                      );

                return place(Builder(
                  builder: (tileContext) => outlined(TimelineBlock(
                    block: block,
                    isDone: _doneBlocks.contains(idx),
                    height: height,
                    goalColor:
                        goal == null ? null : goalColorOf(goal.objective.color),
                    goalName: goal?.objective.name,
                    indicatorName: _blockIndicator(goal),
                    title: _blockTitle(block, goal),
                    onToggleDone: () {
                      if (!_isViewingToday) {
                        _showInfo(context.l10n.onlyTodayBlocks);
                        return;
                      }
                      final newDone = !_doneBlocks.contains(idx);
                      setState(() {
                        if (newDone) {
                          _doneBlocks.add(idx);
                          HapticFeedback.lightImpact();
                        } else {
                          _doneBlocks.remove(idx);
                        }
                      });
                      if (newDone) {
                        // The last block of the day gets the star burst.
                        final (done, total, _) = _progressSummary();
                        celebrate(context,
                            anchor: tileContext, burst: done >= total);
                      }
                      _persistToggle(block, newDone);
                    },
                    onQuickAdjust: (request) {
                      _adjustCtrl.text = request;
                      _adjust();
                    },
                    onMoveLater: () => _moveLater(idx),
                  )),
                ));
              }),

              // ── Now metric ───────────────────────────────────────
              if (showNow)
                Positioned(
                  top: nowOffset - 1,
                  left: _kAxisWidth - 6,
                  right: 0,
                  child: const NowIndicator(),
                ),
            ],
          ),
        );
      }),
    );
  }

  List<Widget> _buildHourGrid(
      int firstMin, int lastMin, _TimelineLayout layout) {
    final widgets = <Widget>[];
    final startHour = (firstMin / 60).ceil();
    final endHour = (lastMin / 60).floor();

    for (var h = startHour; h <= endHour; h++) {
      final top = layout.y(h * 60);
      widgets.add(Positioned(
        top: top - 8,
        left: 0,
        width: _kAxisWidth,
        child: Text(
          // After midnight of a day that runs past it: 00:00, 01:00.
          '${(h % 24).toString().padLeft(2, '0')}:00',
          // Secondary text at full strength: at 40 % the hours were about
          // 2:1 against the background, too faint to read.
          style: TextStyle(
              fontSize: 11,
              color: AppColors.onSurface,
              fontWeight: FontWeight.w500),
          textAlign: TextAlign.right,
        ),
      ));
      widgets.add(Positioned(
        top: top,
        left: _kAxisWidth,
        right: 0,
        child: Container(
          height: 1,
          color: AppColors.surface,
        ),
      ));
    }
    return widgets;
  }

  // ── AI Reasoning card ──────────────────────────────────────────────────────

  Widget _buildReasoningCard() {
    if (_plan == null || _plan!.aiReasoning.isEmpty) return const SizedBox();
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.outline, width: 1),
        ),
        child: Column(
          children: [
            InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () =>
                  setState(() => _reasoningExpanded = !_reasoningExpanded),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(children: [
                  const Text('💬', style: TextStyle(fontSize: 14)),
                  const SizedBox(width: 8),
                  Text(context.l10n.howThisScheduleWasMade,
                      style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.onSurface.withValues(alpha: 0.75))),
                  const Spacer(),
                  Icon(
                    _reasoningExpanded ? Icons.expand_less : Icons.expand_more,
                    size: 18,
                    color: AppColors.onSurface.withValues(alpha: 0.55),
                  ),
                ]),
              ),
            ),
            if (_reasoningExpanded)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                child: Text(
                  _plan!.aiReasoning,
                  style: TextStyle(
                      fontSize: 13,
                      color: AppColors.onSurface.withValues(alpha: 0.75),
                      height: 1.6),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // ── FAB (adjust) ───────────────────────────────────────────────────────────

  Widget _buildFAB() {
    return FloatingActionButton.extended(
      backgroundColor: AppColors.violet,
      onPressed: _generating ? null : _showAdjustSheet,
      icon: _generating
          ? const SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(
                  strokeWidth: 2, color: Colors.white))
          : const Icon(Icons.tune_rounded),
      label: Text(_generating
          ? (_adjusting ? context.l10n.adjusting : context.l10n.generating)
          : context.l10n.adjustPlan),
    );
  }

  Future<void> _showAdjustSheet() async {
    final l = context.l10n;
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => Padding(
        padding: EdgeInsets.fromLTRB(
            20, 16, 20, MediaQuery.of(ctx).viewInsets.bottom + 36),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.outline,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Row(children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFF60A5FA).withAlpha(30),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.tune_rounded,
                    color: Color(0xFF60A5FA), size: 18),
              ),
              const SizedBox(width: 12),
              Text(l.adjustPlan,
                  style: const TextStyle(
                      fontSize: 17, fontWeight: FontWeight.w700)),
            ]),
            const SizedBox(height: 20),
            TextField(
              controller: _adjustCtrl,
              maxLines: 3,
              autofocus: true,
              style: const TextStyle(fontSize: 14),
              decoration: InputDecoration(
                hintText: l.adjustHint,
                filled: true,
                fillColor: AppColors.surfaceHigh,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.all(14),
              ),
            ),
            const SizedBox(height: 14),
            Row(children: [
              Expanded(
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: AppColors.outline),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: () => Navigator.pop(ctx),
                  child: Text(l.cancel),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                // FIX (cycle #39): disabled while the request is blank or
                // whitespace-only -- it used to close the sheet and let
                // _adjust() silently return on its own trim() guard. Only
                // the button listens, so the TextField keeps its focus.
                child: ValueListenableBuilder<TextEditingValue>(
                  valueListenable: _adjustCtrl,
                  builder: (_, value, __) => FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF60A5FA),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    onPressed: value.text.trim().isEmpty
                        ? null
                        : () {
                            Navigator.pop(ctx);
                            _adjust();
                          },
                    child: Text(l.applyAdjustment,
                        style: const TextStyle(fontSize: 15)),
                  ),
                ),
              ),
            ]),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: TextButton.icon(
                onPressed: () {
                  Navigator.pop(ctx);
                  _confirmStartOver();
                },
                icon: Icon(Icons.refresh,
                    size: 16,
                    color: AppColors.onSurface.withValues(alpha: 0.55)),
                label: Text(l.startOver,
                    style: TextStyle(
                        color: AppColors.onSurface.withValues(alpha: 0.55))),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// TIMELINE LAYOUT
// ═══════════════════════════════════════════════════════════════════════════════

/// One tile of the Today timeline: a plan block ([index] into the plan's
/// blocks, [block] the part shown) or a read-only calendar meeting
/// ([meeting]). [start]/[end] are minutes from midnight (end up to 1440).
class _TimelineItem {
  final int? index;
  final DayBlock? block;
  final ExternalBusyBlock? meeting;
  final int start;
  final int end;

  const _TimelineItem.plan(
      int this.index, DayBlock this.block, this.start, this.end)
      : meeting = null;

  _TimelineItem.meeting(ExternalBusyBlock event)
      : meeting = event,
        index = null,
        block = null,
        start = event.startMinute,
        end = event.endMinute;
}

/// Where each block of the Today timeline goes, and where any minute of the
/// day falls on it.
///
/// Blocks (plan blocks and calendar meetings, sorted by start) are stacked top to bottom with the heights TodayScreen measured for
/// them (their duration at [minuteHeight] px per minute, or more when their
/// full title needs it); gaps between blocks keep the plain per-minute scale.
/// Blocks, hour lines, the now line and the auto-scroll all go through this,
/// so they stay aligned when a block grows past its duration.
class _TimelineLayout {
  static const double minuteHeight = 1.4;

  /// The tiles laid out, in the same order as [tops] and [heights].
  final List<_TimelineItem> items;
  final List<double> tops = [];
  final List<double> heights;
  // (minute, y) points, non-decreasing in both; y() interpolates between
  // them.
  final List<(int, double)> _anchors = [];
  late final double totalHeight;
  late final int firstMinute;

  _TimelineLayout(this.items, this.heights) {
    firstMinute = items.first.start;
    var minute = firstMinute;
    var y = 0.0;
    for (var i = 0; i < items.length; i++) {
      final start = items[i].start;
      final end = items[i].end;
      // Out-of-order/overlapping blocks just stack after the previous one.
      if (start > minute) {
        y += (start - minute) * minuteHeight;
        minute = start;
      }
      _anchors.add((minute, y));
      tops.add(y);
      y += heights[i];
      if (end > minute) minute = end;
      _anchors.add((minute, y));
    }
    totalHeight = y;
  }

  double y(int minute) {
    final first = _anchors.first;
    if (minute <= first.$1) return (minute - first.$1) * minuteHeight;
    for (var i = 0; i + 1 < _anchors.length; i++) {
      final (m0, y0) = _anchors[i];
      final (m1, y1) = _anchors[i + 1];
      if (minute <= m1) {
        if (m1 == m0) return y0;
        // Spread proportionally, so a now line inside a grown block still
        // lands the right fraction of the way through it.
        return y0 + (y1 - y0) * (minute - m0) / (m1 - m0);
      }
    }
    final (mLast, yLast) = _anchors.last;
    return yLast + (minute - mLast) * minuteHeight;
  }
}
