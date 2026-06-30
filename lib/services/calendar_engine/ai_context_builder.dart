import '../models/models.dart';
import 'annual_event_scheduler.dart';
import 'objective_pacing.dart';
import 'plan_summary.dart';
import 'schedule_analysis.dart';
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

  static List<Map<String, dynamic>> _buildObjectivesContext(
      List<Objective> objectives, DateTime today, int availableMinutes) {
    final allocation = ObjectivePacing.allocateMinutesToIndicators(
        objectives, today, availableMinutes);

    return objectives.map((m) {
      final daysLeft = m.deadline.difference(today).inDays;

      final metrics = m.metrics.map((ind) {
        final urgency = ObjectivePacing.urgency(ind, today);
        final dailyPace = ObjectivePacing.requiredDailyPace(ind, today);
        final isDone = ind.current >= ind.target;

        return {
          'id': ind.id,
          'engine_id': ind.engineId,
          'name': ind.name,
          'action_description': ind.actionDescription,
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
          'allocated_minutes_today': allocation[ind.engineId] ?? 0,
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
    DateTime? now, // injectable for tests; defaults to wall-clock time
  }) {
    final currentMoment = now ?? DateTime.now();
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
    final isToday = date.year == currentMoment.year &&
        date.month == currentMoment.month &&
        date.day == currentMoment.day;
    final isReplanning = isToday && (userPrompt?.trim().isNotEmpty ?? false);

    // Minutes consumed by fixed template blocks — metrics get the rest.
    final templateMinutes = template
            ?.blocksForDay(dow)
            .fold<int>(0, (sum, b) => sum + b.durationMinutes) ??
        0;
    final availableForIndicators =
        (maxActive - templateMinutes).clamp(0, maxActive);
    final recommended =
        ObjectivePacing.recommendedMinutesToday(objectives, date);

    if (recommended > availableForIndicators) {
      warnings.add(PlanWarning('metrics_exceed_available_time', {
        'recommended_minutes': recommended,
        'available_minutes': availableForIndicators,
      }));
    }

    return {
      'target_date': TimeUtils.dateOnly(date),
      'weekday': _days[dow],
      'is_weekend': date.weekday >= 6,
      'current_time': TimeUtils.fmt(currentMoment),
      'is_replanning': isReplanning,

      'activation_level': effective.name,
      'activation_label': effective.label,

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

      'template_blocks': template
              ?.blocksForDay(dow)
              .map((b) => {
                    'start': TimeUtils.fmt(b.start),
                    'end': TimeUtils.fmt(b.end),
                    'action': b.action.name,
                    'description': b.description,
                    'priority': b.priority,
                  })
              .toList() ??
          [],
      'template_blocks_note':
          'Fixed recurring commitments. Never remove, shrink, or move them.',

      'today_events': AnnualEventScheduler.eventsOnDate(events, date)
          .map((e) => {
                'name': e.name,
                'notes': e.notes,
                'post_actions': e.postActions
                    .map((p) => {
                          'description': p.description,
                          'deadline_hours': p.deadlineHours,
                        })
                    .toList(),
              })
          .toList(),

      'prep_events': AnnualEventScheduler.eventsInPrepWindow(events, date)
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
      'post_action_events':
          AnnualEventScheduler.eventsNeedingPostActions(events, date)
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
      'objectives':
          _buildObjectivesContext(objectives, date, availableForIndicators),
      'available_minutes_for_metrics': availableForIndicators,
      'recommended_minutes_today': recommended,
      'scheduling_note': 'Events and template blocks are scheduled first. '
          'All remaining time belongs to metrics. '
          'Use allocated_minutes_today per metric to size blocks. '
          'Behind-pace metrics have been given proportionally more time.',

      'recent_days': PlanSummary.summariseRecentPlans(recentPlans),
      'recent_days_note':
          'Avoid scheduling the same action_type every single day. '
              'Vary the plan while still respecting objectives and metrics.',

      'user_prompt': userPrompt ?? '',
      'warnings': warnings.map((w) => w.toJson()).toList(),
    };
  }
}
