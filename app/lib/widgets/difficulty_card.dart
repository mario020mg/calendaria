import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../l10n/l10n.dart';
import '../services/calendar_engine/objective_difficulty.dart';
import '../theme/app_theme.dart';
import '../utils/duration_format.dart';
import '../theme/app_metrics.dart';

/// "Dificultad": how hard it is to reach every objective (see
/// [ObjectiveDifficulty]), with the three numbers it comes from.
class DifficultyCard extends StatelessWidget {
  const DifficultyCard({super.key, required this.report});

  final DifficultyReport report;

  static Color colorFor(BuildContext context, DifficultyLevel level) {
    final status = AppStatusColors.of(context);
    return switch (level) {
      DifficultyLevel.easy => status.success,
      DifficultyLevel.moderate => status.moderate,
      DifficultyLevel.hard => status.warning,
      DifficultyLevel.veryHard => status.severe,
      DifficultyLevel.unreachable => Theme.of(context).colorScheme.error,
    };
  }

  String _summary(BuildContext context) {
    final l = context.l10n;
    final r = report;
    if (r.overdueCount > 0) {
      return l.difficultyOverdue(r.overdueCount);
    }
    final date = DateFormat.MMMd(context.dateLocale).format(r.tightestDeadline);
    if (r.load.isInfinite) {
      return l.difficultyNoFreeTime(date);
    }
    final pct = (r.load * 100).round();
    return r.load > 1
        ? l.difficultyOverLoad(date, pct)
        : l.difficultyLoad(date, pct);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final r = report;
    final color = colorFor(context, r.level);
    final muted =
        theme.textTheme.bodySmall?.copyWith(color: cs.onSurfaceVariant);

    Widget row(IconData icon, String text) => Padding(
          padding: const EdgeInsets.only(top: AppSpace.sm),
          child: Row(children: [
            Icon(icon, size: 16, color: cs.onSurfaceVariant),
            const SizedBox(width: AppSpace.sm),
            Expanded(child: Text(text, style: muted)),
          ]),
        );

    final events = r.eventMinutes > 0
        ? l.difficultyEventsReserved(
            r.eventCount, formatMinutes(r.eventMinutes))
        : l.difficultyEvents(r.eventCount);

    return Card(
      margin: const EdgeInsets.symmetric(
          horizontal: AppSpace.lg, vertical: AppSpace.sm),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.card),
        side: BorderSide(color: color.withValues(alpha: 0.5)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpace.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              Text(l.difficultyTitle,
                  style: theme.textTheme.titleSmall
                      ?.copyWith(fontWeight: FontWeight.w600)),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: AppSpace.md, vertical: AppSpace.xs),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
                child: Text(
                  r.level.localized(l),
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: color,
                  ),
                ),
              ),
            ]),
            const SizedBox(height: AppSpace.sm),
            Text(_summary(context), style: theme.textTheme.bodyMedium),
            const SizedBox(height: AppSpace.xs),
            row(Icons.timer_outlined,
                l.difficultyNeededPerDay(formatMinutes(r.neededMinutesPerDay))),
            row(Icons.event_available_outlined,
                l.difficultyFreePerDay(formatMinutes(r.freeMinutesPerDay))),
            row(Icons.celebration_outlined, events),
          ],
        ),
      ),
    );
  }
}
