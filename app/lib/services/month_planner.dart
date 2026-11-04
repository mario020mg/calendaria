import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../db/daos/annual_event_dao.dart';
import '../db/daos/day_plan_dao.dart';
import '../db/daos/objective_dao.dart';
import '../db/daos/user_config_dao.dart';
import '../db/daos/week_template_dao.dart';
import '../db/repository.dart';
import '../models/models.dart';
import 'ai_service.dart';
import 'calendar_engine/ai_context_builder.dart';
import 'calendar_engine/objective_difficulty.dart';
import 'calendar_engine/time_utils.dart';
import 'calendar_sync_service.dart';
import 'calendar_sync_settings.dart';

/// "Generate month": every day of a month, from today on, planned the same
/// way "Generate" plans one day on Hoy -- `AiContextBuilder.buildContext`
/// then `AiService.buildLocalPlan`, with the day's week template, events and
/// calendar meetings, no AI. Days are planned in order and each one counts
/// the reps the days before it hold as done ([afterPlan]), so the reps due
/// are spread over the month instead of every day asking for the same ones,
/// and rep times follow the practice curve those days build up.
class MonthPlanner {
  MonthPlanner({
    DayPlanDao? dayPlanDao,
    UserConfigDao? userConfigDao,
    WeekTemplateDao? weekTemplateDao,
    AnnualEventDao? annualEventDao,
    ObjectiveDao? objectiveDao,
  })  : _dayPlanDao = dayPlanDao ?? Repository.instance.dayPlan,
        _userConfigDao = userConfigDao ?? Repository.instance.userConfig,
        _weekTemplateDao =
            weekTemplateDao ?? Repository.instance.weekTemplate,
        _annualEventDao = annualEventDao ?? Repository.instance.annualEvent,
        _objectiveDao = objectiveDao ?? Repository.instance.objective;

  final DayPlanDao _dayPlanDao;
  final UserConfigDao _userConfigDao;
  final WeekTemplateDao _weekTemplateDao;
  final AnnualEventDao _annualEventDao;
  final ObjectiveDao _objectiveDao;

  /// The days of [month] that can be planned: from [today] (a plan day,
  /// see `TimeUtils.planDay`) to the month's last day. Empty for a past
  /// month.
  static List<DateTime> daysToPlan(DateTime month, DateTime today) {
    final first = DateTime(month.year, month.month, 1);
    final last = DateTime(month.year, month.month + 1, 0);
    final day0 = DateUtils.dateOnly(today);
    var d = first.isBefore(day0) ? day0 : first;
    return [
      for (; !d.isAfter(last); d = DateTime(d.year, d.month, d.day + 1)) d,
    ];
  }

  /// [objectives] as they'd be once [plan]'s indicator blocks are done:
  /// each block's reps added to its indicator and to its practice level on
  /// the plan's day. Blocks already done are skipped -- their reps are in
  /// the indicators already.
  static List<Objective> afterPlan(List<Objective> objectives, DayPlan plan) {
    final reps = <int, double>{};
    for (final b in plan.blocks) {
      final id = b.metricId;
      final r = b.reps;
      if (id == null || r == null || r <= 0 || b.isDone) continue;
      reps[id] = (reps[id] ?? 0) + r;
    }
    if (reps.isEmpty) return objectives;
    final day = DateUtils.dateOnly(plan.targetDate);
    return [
      for (final o in objectives)
        o.copyWith(metrics: [
          for (final m in o.metrics)
            if (m.id != null && reps.containsKey(m.id))
              // Practice first: an untracked level starts from `current`.
              m
                  .practised(reps[m.id]!, day)
                  .copyWith(current: m.current + reps[m.id]!)
            else
              m,
        ]),
    ];
  }

  // Months made with "Generate month" ('yyyy-MM' → activation level name),
  // and the day they were last refreshed (see [refreshDaily]).
  static const _monthsKey = 'month_plans';
  static const _refreshedKey = 'month_plans_refreshed';

  static String _monthKey(DateTime m) =>
      '${m.year}-${m.month.toString().padLeft(2, '0')}';

  /// Plans [month]'s days from today on and saves them. With
  /// [keepExisting], days that already have a plan stay as they are (their
  /// reps still count for the days after them); otherwise they are planned
  /// again, today's done blocks kept done as on Hoy. [onProgress] gets
  /// (days handled, days in all). Returns how many plans were saved. The
  /// month is remembered, so [refreshDaily] keeps it up to date.
  Future<int> generate({
    required DateTime month,
    required ActivationLevel level,
    bool keepExisting = true,
    Locale? locale,
    void Function(int done, int total)? onProgress,
    DateTime? now, // injectable for tests
  }) async {
    final saved = await _planMonth(
      month: month,
      level: level,
      keep: (_, __) => keepExisting,
      locale: locale,
      onProgress: onProgress,
      now: now,
    );
    try {
      final prefs = await SharedPreferences.getInstance();
      final months = _readMonths(prefs)..[_monthKey(month)] = level.name;
      await prefs.setString(_monthsKey, jsonEncode(months));
    } catch (e) {
      debugPrint('MonthPlanner: month not remembered: $e');
    }
    return saved;
  }

  static Map<String, String> _readMonths(SharedPreferences prefs) {
    try {
      return (jsonDecode(prefs.getString(_monthsKey) ?? '{}') as Map)
          .cast<String, String>();
    } catch (_) {
      return {};
    }
  }

  /// Whether [refreshDaily] would plan anything today: it hasn't run this
  /// plan day and a generated month still has days ahead. Changes nothing.
  Future<bool> refreshDue({DateTime? now}) async {
    final prefs = await SharedPreferences.getInstance();
    await _userConfigDao.getConfig(); // usable hours for planDay
    final today = TimeUtils.planDay(now ?? DateTime.now());
    if (prefs.getString(_refreshedKey) == TimeUtils.dateOnly(today)) {
      return false;
    }
    return _readMonths(prefs)
        .keys
        .any((k) => daysToPlan(DateTime.parse('$k-01'), today).isNotEmpty);
  }

  /// Once a day (the first call each plan day): every generated month that
  /// still has days ahead is planned again from today, with today's real
  /// progress, so a missed or extra day spreads over the days left. Months
  /// go in order, each counting the one before. Days changed by hand stay:
  /// a plan made with instructions for the AI, and today once any block of
  /// it is done. Returns whether any plan was saved.
  Future<bool> refreshDaily({Locale? locale, DateTime? now}) async {
    final moment = now ?? DateTime.now();
    final prefs = await SharedPreferences.getInstance();
    await _userConfigDao.getConfig(); // usable hours for planDay
    final today = TimeUtils.planDay(moment);
    final todayKey = TimeUtils.dateOnly(today);
    if (prefs.getString(_refreshedKey) == todayKey) return false;
    await prefs.setString(_refreshedKey, todayKey);

    final months = _readMonths(prefs);
    // Months already over are forgotten.
    months.removeWhere((k, _) =>
        daysToPlan(DateTime.parse('$k-01'), today).isEmpty);
    await prefs.setString(_monthsKey, jsonEncode(months));

    var saved = 0;
    for (final key in months.keys.toList()..sort()) {
      final level = ActivationLevel.values
              .where((l) => l.name == months[key])
              .firstOrNull ??
          ActivationLevel.normal;
      saved += await _planMonth(
        month: DateTime.parse('$key-01'),
        level: level,
        keep: (plan, isToday) =>
            plan.userPrompt.trim().isNotEmpty ||
            (isToday && plan.blocks.any((b) => b.isDone)),
        locale: locale,
        now: moment,
      );
    }
    return saved > 0;
  }

  Future<int> _planMonth({
    required DateTime month,
    required ActivationLevel level,
    required bool Function(DayPlan existing, bool isToday) keep,
    Locale? locale,
    void Function(int done, int total)? onProgress,
    DateTime? now,
  }) async {
    final moment = now ?? DateTime.now();
    final cfg = await _userConfigDao.getConfig();
    final today = TimeUtils.planDay(moment);
    final days = daysToPlan(month, today);
    if (days.isEmpty) return 0;

    final templates = await _weekTemplateDao.getTemplates();
    final events = await _annualEventDao.getEvents();
    // Reps over 2 hours become more, shorter reps before planning.
    await _objectiveDao.splitLongReps();
    var objectives = await _objectiveDao.getObjectives();
    // Newest first, as getRecentPlans returns them.
    final recent = await _dayPlanDao.getRecentPlans(limit: 7);
    await CalendarSyncSettings.instance.load();

    // Days between today and the month's first day (planning a later
    // month): their saved plans' reps happen before it, so they count.
    for (var d = today;
        d.isBefore(days.first);
        d = DateTime(d.year, d.month, d.day + 1)) {
      final plan = await _dayPlanDao.getPlanForDate(d);
      if (plan != null) objectives = afterPlan(objectives, plan);
    }

    var saved = 0;
    for (final (i, date) in days.indexed) {
      final existing = await _dayPlanDao.getPlanForDate(date);
      final isToday = DateUtils.isSameDay(date, today);
      DayPlan plan;
      if (existing != null && keep(existing, isToday)) {
        plan = existing;
      } else {
        final template =
            ObjectiveDifficulty.templateForDay(templates, date.weekday - 1);
        final ctx = AiContextBuilder.buildContext(
          date: date,
          activation: level,
          cfg: cfg,
          events: events,
          objectives: objectives,
          template: template,
          recentPlans: recent.take(7).toList(),
          // Only today's ticks count; a future day has none.
          doneBlocks: isToday && existing != null
              ? existing.blocks.where((b) => b.isDone).toList()
              : const [],
          now: moment,
          locale: locale,
          busyBlocks: await CalendarSyncService.instance.busyBlocksFor(date),
          // The days just planned here are saved, so each follows the last.
          sameDayAs: cfg.sameDayEveryDay
              ? await _dayPlanDao.getSameDayReference(date, template?.id)
              : null,
        );
        plan = await _dayPlanDao.savePlan(
          AiService.buildLocalPlan(ctx: ctx, cfg: cfg).copyWith(
            templateId: template?.id,
            clearTemplateId: template?.id == null,
            userPrompt: '',
          ),
        );
        saved++;
      }
      objectives = afterPlan(objectives, plan);
      recent.insert(0, plan);
      onProgress?.call(i + 1, days.length);
    }
    return saved;
  }
}
