import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../models/models.dart';
import '../services/calendar_engine/goal_indicators.dart';
import '../services/calendar_engine/objective_pacing.dart';
import '../theme/app_theme.dart';
import '../utils/number_input.dart';
import 'animated_progress.dart';
import 'goal_dot.dart';
import '../theme/app_metrics.dart';

/// Compact card shown in the Objectives list.
///
/// Row 1 — Objective name (left)  |  chevron (right)
/// Row 2 — % of goal (left)    |  badge · acceleration pill (right)
///
/// Speed        = avg daily change in Objective.history over last 7 days
/// Acceleration = speed_this_week − speed_last_week
/// Fallback     = if < 14 days of data, shows speed as "/día" instead
class ObjectiveCard extends StatelessWidget {
  final Objective objective;
  final VoidCallback? onTap;

  const ObjectiveCard({super.key, required this.objective, this.onTap});

  // ── Motion ────────────────────────────────────────────────────────────
  //
  // Step 1: collapse history to one value per day (last entry of that day).
  // Step 2: speed       = lastValueToday - lastValueYesterday
  //         acceleration = speed_today   - speed_yesterday (0 if only 2 days)

  ({double? speed, double? acceleration}) get _motion {
    final history = [...objective.history]
      ..sort((a, b) => a.date.compareTo(b.date));
    if (history.isEmpty) return (speed: null, acceleration: null);

    // Collapse to last value per calendar day
    // Use dateOnly to strip time component so same-day entries share a key
    final Map<DateTime, double> byDay = {};
    for (final e in history) {
      final day = DateUtils.dateOnly(e.date);
      byDay[day] = e.value; // last entry of the day wins
    }

    // Sort into a plain list of values ordered by day
    final values = (byDay.entries.toList()
          ..sort((a, b) => a.key.compareTo(b.key)))
        .map((e) => e.value)
        .toList();

    // Need at least 1 day to compute speed.
    // If only 1 day: previous value = first history entry (the initial value),
    // previous speed = 0.
    if (values.isEmpty) return (speed: null, acceleration: null);

    final double speed;
    final double accel;

    if (values.length == 1) {
      // Only one distinct day — use first history entry as starting point
      final initialValue = history.first.value;
      speed = values.last - initialValue;
      accel = speed; // previous speed was 0
    } else {
      speed = values.last - values[values.length - 2];
      if (values.length >= 3) {
        final speedYesterday =
            values[values.length - 2] - values[values.length - 3];
        accel = speed - speedYesterday;
      } else {
        accel = speed; // previous speed was 0
      }
    }

    return (speed: speed, acceleration: accel);
  }

  /// Speed/acceleration text: 2 decimals below 0.1, 1 below 10, else none,
  /// with the app language's decimal mark (cycle #45). Not `formatDecimal`,
  /// which would round 0.05 up to "0,1".
  static String _motionDigits(double absVal) => absVal < 0.1
      ? absVal.toStringAsFixed(2)
      : absVal < 10
          ? absVal.toStringAsFixed(1)
          : absVal.toStringAsFixed(0);

  /// The signed motion text and its colour. The sign and colour come from
  /// the value as shown: one that rounds to zero ("0.00") is neutral, never
  /// a red "−0.00".
  static (String, Color) _signedMotion(
      double value, Color up, Color down, Color flat) {
    final digits = _motionDigits(value.abs());
    final shown = double.parse(digits);
    final text = withDecimalMark(digits);
    if (shown == 0) return (text, flat);
    return value > 0 ? ('+$text', up) : ('−$text', down);
  }

  // ── Deadline label ────────────────────────────────────────────────────

  /// Returns days remaining, or null if deadline is past.
  ///
  /// FIX (cycle #32): used to diff `objective.deadline` (always midnight,
  /// from `showDatePicker`) directly against a live `DateTime.now()`.
  /// `Duration.inDays` truncates toward zero, so that undercounted by a full
  /// day for virtually any non-midnight "now" -- the same bug class fixed in
  /// `ObjectivePacing` (see `objective_pacing.dart`'s own `_dateOnly`; this
  /// getter already used `DateUtils.dateOnly` for the unrelated `_motion`
  /// calculation above, just not here).
  int? get _daysLeft {
    final diff = DateUtils.dateOnly(objective.deadline)
        .difference(DateUtils.dateOnly(DateTime.now()))
        .inDays;
    return diff >= 0 ? diff : null;
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final daysLeft = _daysLeft;

    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final success = AppStatusColors.of(context).success;

    final pct = objective.progressPct; // already clamped 0–1
    final (:speed, :acceleration) = _motion;
    final metricCount = objective.metrics.length;

    // ── Speed label + color ────────────────────────────────────────────
    String? speedLabel;
    Color speedColor = cs.onSurfaceVariant;
    if (speed != null) {
      final (text, color) =
          _signedMotion(speed, success, cs.error, cs.onSurfaceVariant);
      speedLabel = l.perDay('$text ${objective.unit}');
      speedColor = color;
    }

    // ── Acceleration label + color ──────────────────────────────────────
    String? accelLabel;
    Color accelColor = cs.onSurfaceVariant;
    if (acceleration != null) {
      final (text, color) =
          _signedMotion(acceleration, success, cs.error, cs.onSurfaceVariant);
      accelLabel = l.perDaySquared('$text ${objective.unit}');
      accelColor = color;
    }

    // ── On-track chip ───────────────────────────────────────────────────
    // Behind when any of its indicators is (GoalIndicators, the same the
    // goal's page shows), so the card and the page never disagree. Without
    // indicators, the goal's own logged value against its deadline.
    // A finished objective shows how it ended (or asks) instead.
    final finished = objective.needsReview || objective.outcome != null;
    final now = DateTime.now();
    final behind = GoalIndicators.anyBehind(objective, now);
    final onTrack = finished
        ? null
        : behind != null
            ? !behind
            : ObjectivePacing.isObjectiveOnTrack(objective, now);

    // One screen-reader node for the whole card: the name, the percent, days
    // left, and the status and indicator chips as text. The chips and the
    // name/percent/days rows are excluded below so nothing is read twice.
    final outcomeText = switch (objective.outcome) {
      ObjectiveOutcome.achieved => l.reviewAchievedChip,
      ObjectiveOutcome.missed => l.reviewMissedChip,
      null => l.reviewChip,
    };
    final label = [
      objective.name,
      '${(pct * 100).toStringAsFixed(0)}% ${l.ofGoal}',
      if (daysLeft != null) l.daysCount(daysLeft),
      if (onTrack != null) (onTrack ? l.onTrack : l.behind),
      if (finished) outcomeText,
      if (metricCount > 0) '${l.indicators}: $metricCount',
    ].join(', ');

    // Same tint and border as every other goal-name box (goal_dot.dart).
    return Semantics(
      container: true,
      button: onTap != null,
      onTap: onTap,
      label: label,
      child: Card(
        margin: const EdgeInsets.symmetric(
            horizontal: AppSpace.lg, vertical: AppSpace.sm),
        color: goalTintOf(context, objective.color),
        shape: goalBorderShape(objective.color, radius: AppRadius.card),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadius.card),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
                AppSpace.lg, AppSpace.md, AppSpace.md, AppSpace.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Row 1: name + chevron ──────────────────────────────
                ExcludeSemantics(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      GoalDot(color: objective.color),
                      const SizedBox(width: AppSpace.sm),
                      Expanded(
                        child: Text(
                          objective.name,
                          style: theme.textTheme.titleSmall
                              ?.copyWith(fontWeight: FontWeight.w600),
                          // Two lines, so a long name still reads at large
                          // text scale.
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Icon(Icons.chevron_right_rounded,
                          size: 20, color: cs.onSurfaceVariant),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpace.xs),

                // ── Row 2: % of goal + days left ──────────────────────
                // A Wrap, so at large text scale "days left" moves to its own
                // line on a narrow card instead of splitting mid-phrase.
                ExcludeSemantics(
                  child: Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      // Counts from the old % to the new one with the bar.
                      AnimatedFraction(
                        value: pct,
                        builder: (context, v) => Text(
                          '${(v * 100).toStringAsFixed(0)}%',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: cs.primary,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: AppSpace.xs),
                        child: Text(
                          l.ofGoal,
                          style: theme.textTheme.bodySmall
                              ?.copyWith(color: cs.onSurfaceVariant),
                        ),
                      ),
                      if (daysLeft != null)
                        Padding(
                          padding: const EdgeInsets.only(left: AppSpace.sm),
                          child: Text(
                            '· ${l.daysCount(daysLeft)}',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: daysLeft <= 7
                                  ? cs.error
                                  : cs.onSurfaceVariant,
                              fontWeight: daysLeft <= 7
                                  ? FontWeight.w600
                                  : FontWeight.normal,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpace.sm),

                // ── Progress bar ────────────────────────────────────────
                Semantics(
                  value: '${(pct * 100).toStringAsFixed(0)}%',
                  child: AnimatedProgressBar(
                    value: pct,
                    // A shade of the text colour, so the track shows on
                    // every goal tint in both themes.
                    backgroundColor: cs.onSurface.withValues(alpha: 0.12),
                  ),
                ),

                const SizedBox(height: AppSpace.sm),

                // ── Row 3: status chips ────────────────────────────────
                if (onTrack != null || finished || metricCount > 0)
                  ExcludeSemantics(
                    child: Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: [
                        if (finished) _OutcomeChip(objective: objective),
                        if (onTrack != null) _StatusChip(onTrack: onTrack),
                        if (metricCount > 0)
                          _IndicatorBadge(count: metricCount),
                      ],
                    ),
                  ),

                // ── Row 4: speed + acceleration ────────────────────────
                if (speedLabel != null && (speed ?? 0) != 0 ||
                    (acceleration ?? 0) != 0) ...[
                  const SizedBox(height: AppSpace.xs),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      // Flexible, so at large text scale on a narrow card
                      // the texts wrap instead of overflowing the row.
                      Flexible(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              l.progressSpeed(speedLabel ?? ''),
                              textAlign: TextAlign.end,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: speedColor,
                              ),
                            ),
                            if (accelLabel != null) ...[
                              const SizedBox(height: AppSpace.xs),
                              Text(
                                l.progressAcceleration(accelLabel),
                                textAlign: TextAlign.end,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: accelColor,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
                RequiredPerDayList(
                  daysLeft: daysLeft,
                  // Only the current step of a step-by-step objective.
                  metrics: objective.metricsToWorkOn,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class RequiredPerDayList extends StatelessWidget {
  final List<Metric> metrics;
  final int? daysLeft;

  const RequiredPerDayList({
    super.key,
    required this.metrics,
    required this.daysLeft,
  });

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final cs = Theme.of(context).colorScheme;

    if (daysLeft == null || daysLeft == 0) return const SizedBox.shrink();

    final items = <String>[];

    for (final metric in metrics) {
      final remaining = metric.target - metric.current;
      if (remaining <= 0) continue;

      final perDay = remaining / (daysLeft ?? 1);

      items.add(
        '• ${l.perDay('${formatDecimal(perDay)} ${metric.unit}')}',
      );
    }

    if (items.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(top: AppSpace.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l.requiredLabel,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: cs.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpace.xs),
          ...items.map(
            (e) => Text(
              e,
              style: TextStyle(
                fontSize: 11,
                color: cs.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
// ── On-track chip ──────────────────────────────────────────────────────────

class _StatusChip extends StatelessWidget {
  final bool onTrack;
  const _StatusChip({required this.onTrack});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final color = onTrack ? cs.primary : cs.error;
    return Container(
      padding: const EdgeInsets.symmetric(
          horizontal: AppSpace.sm, vertical: AppSpace.xs),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Text(
        onTrack ? context.l10n.onTrack : context.l10n.behind,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}

// ── Outcome chip ───────────────────────────────────────────────────────────

/// Every indicator done: "how did it go?" until the user says, then
/// whether the goal was reached.
class _OutcomeChip extends StatelessWidget {
  final Objective objective;
  const _OutcomeChip({required this.objective});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final cs = Theme.of(context).colorScheme;
    final (text, icon, color) = switch (objective.outcome) {
      ObjectiveOutcome.achieved => (
          l.reviewAchievedChip,
          Icons.emoji_events_outlined,
          AppStatusColors.of(context).success
        ),
      ObjectiveOutcome.missed => (
          l.reviewMissedChip,
          Icons.flag_outlined,
          cs.onSurfaceVariant
        ),
      null => (l.reviewChip, Icons.touch_app_outlined, cs.primary),
    };
    return Container(
      padding: const EdgeInsets.symmetric(
          horizontal: AppSpace.sm, vertical: AppSpace.xs),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: AppSpace.xs),
          Text(
            text,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Indicator badge ────────────────────────────────────────────────────────

class _IndicatorBadge extends StatelessWidget {
  final int count;
  const _IndicatorBadge({required this.count});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(
          horizontal: AppSpace.sm, vertical: AppSpace.xs),
      decoration: BoxDecoration(
        color: cs.secondaryContainer,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.flag_outlined, size: 11, color: cs.onSecondaryContainer),
          const SizedBox(width: AppSpace.xs),
          Text(
            '$count',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: cs.onSecondaryContainer,
            ),
          ),
        ],
      ),
    );
  }
}
