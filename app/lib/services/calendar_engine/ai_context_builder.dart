import 'dart:ui' show Locale;

import 'package:ai_calendar/models/models.dart';
import 'package:ai_calendar/utils/ai_language.dart';

import 'annual_event_scheduler.dart';
import 'goal_indicators.dart';
import 'objective_pacing.dart';
import 'plan_summary.dart';
import 'time_utils.dart';

/// A warning surfaced to the AI/UI about today's plan. Kept as structured
/// data (code + params) rather than a pre-formatted string, so the message
/// text can be localized at the presentation layer instead of being baked
/// into the engine (the original code hardcoded Spanish strings here).
class PlanWarning {
  final String code;
  final Map<String, dynamic> params;
  const PlanWarning(this.code, [this.params = const {}]);

  Map<String, dynamic> toJson() => {'code': code, 'params': params};
}

class AiContextBuilder {
  static const _days = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday'
  ];

  /// FIX (cycle #32): `days_until_deadline` used to be
  /// `m.deadline.difference(today).inDays`, a raw wall-clock diff between a
  /// midnight deadline (always midnight, from `showDatePicker`) and `today`
  /// (the plan's target date -- `today_screen.dart` always passes its live
  /// `DateTime.now()` clock state here). `Duration.inDays` truncates toward
  /// zero, so that undercounted by a full day for virtually any non-midnight
  /// `today` -- the same bug class fixed in `ObjectivePacing` itself (see
  /// `objective_pacing.dart`'s own `_dateOnly`). The AI reads this field
  /// directly as scheduling context, so an inaccurate figure misinforms the
  /// model, not just the UI.
  static DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

  static List<Map<String, dynamic>> _buildObjectivesContext(
      List<Objective> objectives,
      DateTime today,
      List<IndicatorSession> sessions) {
    final byMetric = {for (final s in sessions) s.metric.engineId: s};

    return objectives.map((m) {
      final daysLeft =
          _dateOnly(m.deadline).difference(_dateOnly(today)).inDays;

      // A step-by-step objective only shows its current step, so the AI
      // can't suggest a later one before it.
      final metrics = m.metricsToWorkOn.map((ind) {
        final urgency =
            ObjectivePacing.urgency(ind, today, start: m.paceStartOf(ind));
        final dailyPace = ObjectivePacing.requiredDailyPace(ind, today);
        final isDone = ind.current >= ind.target;

        return {
          'id': ind.id,
          'engine_id': ind.engineId,
          'name': ind.name,
          'unit': ind.unit,
          'current': ind.current,
          'target': ind.target,
          'deadline': TimeUtils.dateOnly(ind.deadline),
          'is_done': isDone,
          'urgency': urgency.toStringAsFixed(2), // 0.0 on track → 1.0 critical
          'required_daily_pace': isDone
              ? 0
              : dailyPace.isInfinite
                  ? 'overdue'
                  : dailyPace.toStringAsFixed(2),
          'allocated_minutes_today': byMetric[ind.engineId]?.minutes ?? 0,
          'allocated_reps_today': byMetric[ind.engineId]?.reps ?? 0,
          if (m.sequential && !m.usesNeeds)
            'step': '${m.metrics.indexOf(ind) + 1} of ${m.metrics.length}',
        };
      }).toList();

      return {
        'name': m.name,
        'description': m.description,
        'current_value': m.currentValue ?? 'no data yet',
        'goal': m.goal,
        'unit': m.unit,
        'deadline': TimeUtils.dateOnly(m.deadline),
        'days_until_deadline': daysLeft,
        'progress_pct': (m.progressPct * 100).round(),
        if (m.usesNeeds)
          'steps_note': 'Some parts wait for others: only the parts that '
              'can start now are listed; never suggest work on the others.'
        else if (m.sequential)
          'steps_note': 'Step by step: only the current step is listed; '
              'never suggest work on later steps.',
        'metrics': metrics,
      };
    }).toList();
  }

  static Map<String, dynamic> buildContext({
    required DateTime date,
    required ActivationLevel activation,
    required UserConfig cfg,
    required List<AnnualEvent> events,
    required List<Objective> objectives,
    WeekTemplate? template,
    String? userPrompt,
    List<DayPlan> recentPlans = const [],
    // Blocks of today's current plan already marked done. Their reps are
    // already in each metric's `current`; see ObjectivePacing.planSessions.
    List<DayBlock> doneBlocks = const [],
    DateTime? now, // injectable for tests; defaults to wall-clock time
    // The app's active locale: the AI writes its reasoning, descriptions
    // and warnings in this language (English when null or not an EU one).
    Locale? locale,
    // Meetings from the user's own calendars on [date] (see
    // CalendarSyncService.busyBlocksFor): blocked time the plan never uses.
    List<ExternalBusyBlock> busyBlocks = const [],
    // The day to repeat when UserConfig.sameDayEveryDay is on (see
    // DayPlanDao.getSameDayReference): its indicators keep their times.
    DayPlan? sameDayAs,
  }) {
    final currentMoment = now ?? DateTime.now();
    TimeUtils.useConfig(cfg);
    // Until a day that runs past midnight ends, it is still "today".
    final planDay = TimeUtils.planDay(currentMoment);
    final forced = AnnualEventScheduler.computeForcedMin(events, date);
    final warnings = <PlanWarning>[];

    var effective = activation;
    if (forced != null && activation.index < forced.index) {
      effective = forced;
      warnings.add(PlanWarning('activation_raised_by_event', {
        'level': effective.label,
      }));
    }

    final (minActive, maxActive) =
        TimeUtils.targetActiveMinutes(cfg, effective);
    final dow = date.weekday - 1;
    final isToday = date.year == planDay.year &&
        date.month == planDay.month &&
        date.day == planDay.day;
    final isReplanning = isToday && (userPrompt?.trim().isNotEmpty ?? false);

    final doneToday = <int, double>{};
    for (final b in doneBlocks) {
      final id = b.metricId;
      final reps = b.reps;
      if (id != null && reps != null) {
        doneToday[id] = (doneToday[id] ?? 0) + reps;
      }
    }

    // The plan is always worked out in this order (see PlanBreakdown):
    // 1. time the day has → 2. reps due today → 3. time they take →
    // 4. events → 5. fixed schedule → what's left for the indicators.
    final sessions =
        ObjectivePacing.planSessions(objectives, date, doneToday: doneToday);
    final todayEvents = AnnualEventScheduler.eventsOnDate(events, date);
    final prepEvents = AnnualEventScheduler.eventsInPrepWindow(events, date);
    final postActionEvents =
        AnnualEventScheduler.eventsNeedingPostActions(events, date);
    final fixedBlocks = template?.blocksForDay(dow) ?? const <TemplateBlock>[];

    final breakdown = PlanBreakdown(
      usableStart: TimeUtils.fmt(cfg.usableStart),
      usableEnd: TimeUtils.fmt(cfg.usableEnd),
      usableMinutes: TimeUtils.usableMinutes(cfg),
      activationLabel: effective.label,
      // The whole usable window: the plan fills it with the reps due, so the
      // activation level's active-time target isn't the limit here.
      maxActiveMinutes: TimeUtils.usableMinutes(cfg),
      indicators: [
        for (final s in sessions)
          if (s.minutes > 0) // not only extra reps
            BreakdownIndicator(
              name: s.metric.name,
              unit: s.metric.unit,
              repsToday: s.reps,
              remaining: s.metric.remaining,
              deadline: _dateOnly(s.metric.deadline),
              daysLeft: _dateOnly(s.metric.deadline)
                  .difference(_dateOnly(date))
                  .inDays,
              minutes: s.minutes,
            ),
      ],
      events: [
        for (final e in todayEvents)
          BreakdownEvent(
            name: e.name,
            kind: BreakdownEventKind.today,
            durationMinutes: e.slot != null
                ? TimeUtils.eventMinutes(e, cfg)
                : e.durationMinutes,
          ),
        for (final r in prepEvents)
          BreakdownEvent(
            name: r.event.name,
            kind: BreakdownEventKind.prep,
            daysUntil: r.daysUntil,
          ),
        for (final r in postActionEvents)
          BreakdownEvent(
            name: r.event.name,
            kind: BreakdownEventKind.postAction,
          ),
      ],
      fixedBlocks: [
        for (final b in fixedBlocks)
          BreakdownFixedBlock(
            start: TimeUtils.fmt(b.start),
            end: TimeUtils.fmt(b.end),
            description: b.description,
            minutes: b.durationMinutes,
          ),
      ],
    );

    // Not enough time: the plan stays inside the usable window, so the
    // least urgent reps may not make it in.
    if (breakdown.overflowMinutes > 0) {
      warnings.add(PlanWarning('metrics_exceed_available_time', {
        'recommended_minutes': breakdown.neededMinutes,
        'available_minutes': breakdown.freeMinutes,
      }));
    }

    return {
      'target_date': TimeUtils.dateOnly(date),
      'weekday': _days[dow],
      'is_weekend': date.weekday >= 6,
      'current_time': TimeUtils.fmt(currentMoment),
      'is_today': isToday,
      'is_replanning': isReplanning,

      'activation_level': effective.name,
      'activation_label': effective.label,

      // When the user wakes up and goes to bed (context only: blocks still
      // go inside usable_start–usable_end).
      'wake_time': TimeUtils.fmt(cfg.wakeTime),
      'bed_time': TimeUtils.fmt(cfg.bedTime),
      'usable_start': TimeUtils.fmt(cfg.usableStart),
      'usable_end': TimeUtils.fmt(cfg.usableEnd),
      'usable_total_minutes': TimeUtils.usableMinutes(cfg),
      'target_active_min': minActive,
      'target_active_max': maxActive,
      'max_context_switches': cfg.maxContextSwitches,
      'transition_buffer': cfg.transitionBufferMinutes,

      'energy_peak': {
        'start': TimeUtils.fmt(cfg.energyPeakStart),
        'end': TimeUtils.fmt(cfg.energyPeakEnd),
        'note': 'Schedule cognitively demanding tasks here',
      },
      'energy_valley': {
        'start': TimeUtils.fmt(cfg.energyValleyStart),
        'end': TimeUtils.fmt(cfg.energyValleyEnd),
        'note': 'Schedule light or restorative tasks here',
      },

      'template_blocks': fixedBlocks
          .map((b) => {
                'start': TimeUtils.fmt(b.start),
                'end': TimeUtils.fmt(b.end),
                'action': b.action.name,
                'description': b.description,
                'priority': b.priority,
              })
          .toList(),
      'template_blocks_note':
          'Fixed recurring commitments. Never remove, shrink, or move them.',

      // Meetings in the user's own calendars. start_minute/end_minute are
      // minutes from midnight (end_minute may be 1440); AiService keeps
      // every plan block off them.
      'external_busy': [
        for (final b in busyBlocks)
          if (b.endMinute > b.startMinute)
            {
              'start': TimeUtils.fmt(b.start),
              'end': b.endMinute >= 24 * 60 ? '24:00' : TimeUtils.fmt(b.end),
              'start_minute': b.startMinute,
              'end_minute': b.endMinute,
              'title': b.title,
              'calendar': b.calendarName,
            },
      ],
      'external_busy_note': 'Meetings in the user\'s calendars. Never place '
          'any block that overlaps them.',

      'today_events': todayEvents.map((e) {
        final slot = e.slot;
        final range = slot == null ? null : TimeUtils.slotRange(slot, cfg);
        return {
          'name': e.name,
          'notes': e.notes,
          // Null: the user finds the time; don't schedule a block. A slot
          // event's time is slot_start–slot_end instead (see
          // TimeUtils.slotRange); AiService forces a block over it.
          'duration_minutes': slot == null ? e.durationMinutes : null,
          if (slot != null) 'slot': slot.name,
          if (range != null) 'slot_start': range.$1.format(),
          if (range != null) 'slot_end': range.$2.format(),
          'post_actions': e.postActions
              .map((p) => {
                    'description': p.description,
                    'deadline_hours': p.deadlineHours,
                  })
              .toList(),
        };
      }).toList(),

      'prep_events': prepEvents
          .map((r) => {
                'name': r.event.name,
                'days_until': r.daysUntil,
                'notes': r.event.notes,
              })
          .toList(),

      // NOTE: now built from per-action-deadline filtering (see
      // AnnualEventScheduler.eventsNeedingPostActions) — only post-actions
      // that are *actually still within their own deadline* are included,
      // including ones due later today, rather than the whole event's
      // post-action list gated on its single longest deadline.
      'post_action_events': postActionEvents
          .map((r) => {
                'name': r.event.name,
                'post_actions': r.due
                    .map((p) => {
                          'description': p.description,
                          'deadline_hours': p.deadlineHours,
                          'action_type': p.actionType.name,
                        })
                    .toList(),
              })
          .toList(),

      // ── Objectives & metrics ───────────────────────────────────────
      // Remaining time after fixed blocks is pre-allocated to metrics
      // weighted by how many minutes each genuinely needs today (see
      // ObjectivePacing). The AI should respect allocated_minutes_today
      // per metric when building blocks.
      'objectives': _buildObjectivesContext(objectives, date, sessions),
      // What the plan must contain: one entry per indicator with work
      // today, most urgent first. AiService enforces these reps on the
      // AI's answer (see AiService._enforceIndicatorSessions).
      'indicator_sessions': [
        for (final s in sessions)
          {
            'indicator_id': s.metric.engineId,
            'metric_id': s.metric.id,
            // So all of one objective's indicators are kept together.
            'objective_id': s.metric.ObjectiveId,
            'name': s.metric.name,
            'unit': s.metric.unit,
            // Its tree part and goal: the app guesses a block's kind
            // (study, exercise…) from these when no AI chose one.
            'task': GoalIndicators.taskTitle(s.metric),
            if (s.metric.groups.isNotEmpty) 'indicator': s.metric.groups.last,
            'goal': objectives
                    .where((o) => o.id == s.metric.ObjectiveId)
                    .firstOrNull
                    ?.name ??
                '',
            'reps_today': s.reps,
            'whole_reps': s.wholeReps,
            // Today's reps' average on the practice curve, from how
            // practised the user is that day (the next rep's time when only
            // extra reps are left): blocks shrink with steady practice, so
            // more reps fit in a day, and grow again after days off.
            'minutes_per_rep': s.metric.minutesPerRepNext(s.reps, date),
            if (s.metric.maxRepsPerDay != null)
              'max_reps_per_day': s.metric.maxRepsPerDay,
            // The only hours it may go in (see Metric.timeFrom).
            if (s.metric.timeFrom != null) 'time_from': s.metric.timeFrom,
            if (s.metric.timeTo != null) 'time_to': s.metric.timeTo,
            if (s.metric.isPriority) 'priority': true,
            'minutes_today': s.minutes,
            // More reps the app adds itself into time still free once
            // every session is placed (see AiService._fillFreeTime).
            if (s.extraReps > 0) 'extra_reps': s.extraReps,
            'urgency': s.urgency.toStringAsFixed(2),
          },
      ],
      // The day to repeat (see AiService._placeSessions).
      if (sameDayAs != null) ...{
        'same_day_blocks': [
          for (final b in sameDayAs.blocks)
            if (b.metricId != null)
              {
                'metric_id': b.metricId,
                'objective_id': [
                  for (final o in objectives)
                    if (o.metrics.any((m) => m.id == b.metricId)) o.id,
                ].firstOrNull,
                'start': TimeUtils.fmt(b.start),
                'end': TimeUtils.fmt(b.end),
                'action': b.action.name,
                'reps': b.reps,
              },
        ],
        'same_day_note': 'Keep each indicator at the time it has in '
            'same_day_blocks unless the user asks otherwise.',
      },
      // Blocks already done today, which a replan must keep as they are
      // (their reps are not part of indicator_sessions any more).
      'done_blocks': [
        for (final b in doneBlocks)
          {
            'start': TimeUtils.fmt(b.start),
            'end': TimeUtils.fmt(b.end),
            'action': b.action.name,
            'description': b.description,
            'origin': b.origin,
            'metric_id': b.metricId,
            'reps': b.reps,
          },
      ],
      // The day's time budget, step by step (see PlanBreakdown).
      'daily_process': breakdown.toJson(),
      'available_minutes_for_metrics': breakdown.freeMinutes,
      'recommended_minutes_today': breakdown.neededMinutes,
      'scheduling_note': 'Place template blocks, today_events with a '
          'slot (exactly slot_start–slot_end) and today_events with a '
          'duration_minutes first, then every indicator_sessions entry: '
          'exactly reps_today reps, minutes_today minutes, in whole reps, '
          'all inside usable_start–usable_end (least urgent reps are left '
          'out if they do not fit). An entry with time_from or time_to only '
          'goes between those times. An entry with priority goes before the '
          'others with its objective_id. Nothing else besides short rests.',

      'recent_days': PlanSummary.summariseRecentPlans(recentPlans),
      'recent_days_note':
          'Avoid scheduling the same action_type every single day. '
              'Vary the plan while still respecting objectives and metrics.',

      'user_prompt': userPrompt ?? '',
      'language': aiLanguage(locale),
      'language_note': 'Write reasoning, block descriptions and any other '
          'text for the user in this language.',
      'warnings': warnings.map((w) => w.toJson()).toList(),
    };
  }
}
