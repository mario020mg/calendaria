import 'package:flutter/material.dart';

import '../models/models.dart';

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

  // ── Deadline label ────────────────────────────────────────────────────

  /// Returns days remaining, or null if deadline is past.
  int? get _daysLeft {
    final diff = objective.deadline.difference(DateTime.now()).inDays;
    return diff >= 0 ? diff : null;
  }

  /// Whether current speed is enough to hit the goal by the deadline.
  bool? _onTrack(double speed) {
    final daysLeft = _daysLeft;
    if (daysLeft == null || daysLeft == 0) return null;
    final remaining = objective.goal - (objective.currentValue ?? 0);
    if (remaining <= 0) return true;
    final needed = remaining / daysLeft; // units/day needed
    return speed >= needed;
  }

  @override
  Widget build(BuildContext context) {
    final daysLeft = _daysLeft;

    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    final pct = objective.progressPct; // already clamped 0–1
    final pctString = '${(pct * 100).toStringAsFixed(0)}%';
    final (:speed, :acceleration) = _motion;
    final metricCount = objective.metrics.length;

    // ── Speed label + color ────────────────────────────────────────────
    String? speedLabel;
    Color speedColor = cs.onSurfaceVariant;
    if (speed != null) {
      final absVal = speed.abs();
      final formatted = absVal < 0.1
          ? absVal.toStringAsFixed(2)
          : absVal < 10
              ? absVal.toStringAsFixed(1)
              : absVal.toStringAsFixed(0);
      final sign = speed >= 0 ? '+' : '−';
      speedLabel = '$sign$formatted ${objective.unit}/día';
      speedColor = speed > 0
          ? const Color(0xFF22C55E)
          : speed < 0
              ? cs.error
              : cs.onSurfaceVariant;
    }

    // ── Acceleration label + color ──────────────────────────────────────
    String? accelLabel;
    Color accelColor = cs.onSurfaceVariant;
    if (acceleration != null) {
      final absVal = acceleration.abs();
      final formatted = absVal < 0.1
          ? absVal.toStringAsFixed(2)
          : absVal < 10
              ? absVal.toStringAsFixed(1)
              : absVal.toStringAsFixed(0);
      final sign = acceleration >= 0 ? '+' : '−';
      accelLabel = '$sign$formatted ${objective.unit}/día²';
      accelColor = acceleration > 0
          ? const Color(0xFF22C55E) // green
          : acceleration < 0
              ? cs.error
              : cs.onSurfaceVariant;
    }

    // ── On-track chip ───────────────────────────────────────────────────
    bool? onTrack;
    if (speed != null) onTrack = _onTrack(speed);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Row 1: name + chevron ──────────────────────────────
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Text(
                      objective.name,
                      style: theme.textTheme.titleSmall
                          ?.copyWith(fontWeight: FontWeight.w600),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Icon(Icons.chevron_right_rounded,
                      size: 20, color: cs.onSurfaceVariant),
                ],
              ),

              const SizedBox(height: 4),

              // ── Row 2: % of goal + days left ──────────────────────
              Row(
                children: [
                  Text(
                    pctString,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: cs.primary,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'del objetivo',
                    style: theme.textTheme.bodySmall
                        ?.copyWith(color: cs.onSurfaceVariant),
                  ),
                  if (daysLeft != null) ...[
                    const SizedBox(width: 8),
                    Text(
                      '· $daysLeft días',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: daysLeft <= 7 ? cs.error : cs.onSurfaceVariant,
                        fontWeight:
                            daysLeft <= 7 ? FontWeight.w600 : FontWeight.normal,
                      ),
                    ),
                  ],
                ],
              ),

              const SizedBox(height: 6),

              // ── Row 3: status chips ────────────────────────────────
              if (onTrack != null || metricCount > 0)
                Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  children: [
                    if (onTrack != null) _StatusChip(onTrack: onTrack),
                    if (metricCount > 0) _IndicatorBadge(count: metricCount),
                  ],
                ),

              // ── Row 4: speed + acceleration ────────────────────────
              if (speedLabel != null && (speed ?? 0) != 0 ||
                  (acceleration ?? 0) != 0) ...[
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Velocidad de progreso: $speedLabel',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: speedColor,
                          ),
                        ),
                        if (accelLabel != null) ...[
                          const SizedBox(height: 2),
                          Text(
                            'Aceleración de progreso: $accelLabel',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: accelColor,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ],
              RequiredPerDayList(
                daysLeft: daysLeft,
                metrics: objective.metrics,
              )
            ],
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
    final cs = Theme.of(context).colorScheme;

    if (daysLeft == null || daysLeft == 0) return const SizedBox.shrink();

    final items = <String>[];

    for (final metric in metrics) {
      final remaining = metric.target - metric.current;
      if (remaining <= 0) continue;

      final perDay = remaining / (daysLeft ?? 1);

      items.add(
        '• ${perDay.toStringAsFixed(1)} ${metric.unit}/día',
      );
    }

    if (items.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Necesario:',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: cs.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 4),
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
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        onTrack ? 'En ritmo' : 'Retrasado',
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: color,
        ),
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
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: cs.secondaryContainer,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.flag_outlined, size: 11, color: cs.onSecondaryContainer),
          const SizedBox(width: 3),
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
