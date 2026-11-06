import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../l10n/l10n.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../utils/duration_format.dart';
import '../utils/number_input.dart';
import '../theme/app_metrics.dart';

/// "Plan de hoy": the steps a day plan was worked out in (see
/// [PlanBreakdown]) — time available, reps due, time they take, events,
/// fixed schedule, and what's left. Collapsed it shows only the result line.
class PlanBreakdownCard extends StatefulWidget {
  const PlanBreakdownCard({
    super.key,
    required this.breakdown,
    this.initiallyExpanded = false,
  });

  final PlanBreakdown breakdown;
  final bool initiallyExpanded;

  @override
  State<PlanBreakdownCard> createState() => _PlanBreakdownCardState();
}

class _PlanBreakdownCardState extends State<PlanBreakdownCard> {
  late bool _expanded = widget.initiallyExpanded;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final b = widget.breakdown;
    final over = b.overflowMinutes;
    final cs = Theme.of(context).colorScheme;

    return Padding(
      padding:
          const EdgeInsets.fromLTRB(AppSpace.lg, AppSpace.md, AppSpace.lg, 0),
      child: Container(
        decoration: BoxDecoration(
          color: cs.surface,
          borderRadius: BorderRadius.circular(AppRadius.card),
          border: Border.all(
            color: over > 0 ? cs.error.withAlpha(80) : cs.outlineVariant,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              borderRadius: BorderRadius.circular(AppRadius.card),
              onTap: () => setState(() => _expanded = !_expanded),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: AppSpace.lg, vertical: AppSpace.md),
                child: Row(children: [
                  const Text('🧮', style: TextStyle(fontSize: 14)),
                  const SizedBox(width: AppSpace.sm),
                  Text(l.breakdownTitle,
                      style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: _muted(cs))),
                  const SizedBox(width: AppSpace.md),
                  Expanded(
                    child: Text(
                      over > 0
                          ? l.breakdownShort(formatMinutes(over))
                          : l.breakdownNeeded(formatMinutes(b.neededMinutes),
                              formatMinutes(b.freeMinutes)),
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          fontSize: 12,
                          color: over > 0 ? cs.error : cs.onSurfaceVariant),
                    ),
                  ),
                  Icon(
                    _expanded ? Icons.expand_less : Icons.expand_more,
                    size: 18,
                    color: cs.onSurfaceVariant.withValues(alpha: 0.5),
                  ),
                ]),
              ),
            ),
            if (_expanded)
              Padding(
                padding: const EdgeInsets.fromLTRB(
                    AppSpace.lg, 0, AppSpace.lg, AppSpace.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: _steps(context, b),
                ),
              ),
          ],
        ),
      ),
    );
  }

  /// Labels and step titles: muted, one step quieter than the body text.
  static Color _muted(ColorScheme cs) =>
      cs.onSurfaceVariant.withValues(alpha: 0.7);

  List<Widget> _steps(BuildContext context, PlanBreakdown b) {
    final l = context.l10n;
    final todayEvents =
        b.events.where((e) => e.kind == BreakdownEventKind.today).toList();
    final otherEvents =
        b.events.where((e) => e.kind != BreakdownEventKind.today).toList();

    return [
      _step(context, '1', l.breakdownStepTime, [
        '${b.usableStart}–${b.usableEnd} (${formatMinutes(b.usableMinutes)})',
        l.breakdownMaxActive(localizedActivation(l, b.activationLabel),
            formatMinutes(b.maxActiveMinutes)),
      ]),
      _step(context, '2', l.breakdownStepReps, [
        if (b.indicators.isEmpty) l.breakdownNothingDue,
        for (final i in b.indicators)
          l.breakdownRepsLine(
              i.name,
              '${formatDecimal(i.repsToday)} ${i.unit}',
              '${formatDecimal(i.remaining)} ${i.unit}',
              _deadlineText(context, i)),
      ]),
      _step(context, '3', l.breakdownStepNeeded, [
        for (final i in b.indicators) '${i.name}: ${formatMinutes(i.minutes)}',
        l.breakdownTotal(formatMinutes(b.neededMinutes)),
      ]),
      _step(context, '4', l.breakdownStepEvents, [
        if (b.events.isEmpty) l.breakdownNoEvents,
        for (final e in todayEvents)
          e.durationMinutes != null
              ? l.breakdownEventReserved(
                  e.name, formatMinutes(e.durationMinutes!))
              : l.breakdownEventNoDuration(e.name),
        for (final e in otherEvents)
          e.kind == BreakdownEventKind.prep
              ? l.breakdownEventPrep(e.name, e.daysUntil ?? 0)
              : l.breakdownEventPostActions(e.name),
      ]),
      _step(context, '5', l.breakdownStepFixed, [
        if (b.fixedBlocks.isEmpty) l.breakdownNoFixed,
        for (final f in b.fixedBlocks)
          '${f.start}–${f.end} '
              '${f.description.isEmpty ? '' : '${f.description} '}'
              '(${formatMinutes(f.minutes)})',
      ]),
      const SizedBox(height: AppSpace.xs),
      _result(context, b),
    ];
  }

  String _deadlineText(BuildContext context, BreakdownIndicator i) {
    final l = context.l10n;
    final date = DateFormat.Md(context.dateLocale).format(i.deadline);
    if (i.daysLeft < 0) return l.breakdownDeadlinePassed(date);
    if (i.daysLeft == 0) return l.breakdownDeadlineToday;
    return l.breakdownDeadlineUntil(date, i.daysLeft);
  }

  Widget _step(
      BuildContext context, String n, String title, List<String> lines) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpace.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 20,
            child: Text('$n.',
                style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: _muted(cs))),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: _muted(cs))),
                for (final l in lines)
                  Padding(
                    padding: const EdgeInsets.only(top: AppSpace.xs),
                    child: Text(l,
                        style: TextStyle(
                            fontSize: 12,
                            color: cs.onSurfaceVariant,
                            height: 1.4)),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _result(BuildContext context, PlanBreakdown b) {
    final l = context.l10n;
    final cs = Theme.of(context).colorScheme;
    final over = b.overflowMinutes;
    final color = over > 0 ? cs.error : AppStatusColors.of(context).success;
    final free = '${l.breakdownFreeForIndicators}: '
        '${formatMinutes(b.maxActiveMinutes)}'
        '${b.eventMinutes > 0 ? ' − ${l.breakdownMinusEvents(formatMinutes(b.eventMinutes))}' : ''}'
        '${b.fixedMinutes > 0 ? ' − ${l.breakdownMinusFixed(formatMinutes(b.fixedMinutes))}' : ''}'
        ' = ${formatMinutes(b.freeMinutes)}';
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('→ ', style: TextStyle(fontSize: 12, color: color)),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(free,
                  style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant)),
              const SizedBox(height: AppSpace.xs),
              Text(
                over > 0
                    ? '⚠️ ${l.breakdownNotEnough(formatMinutes(over))}'
                    : '✓ ${l.breakdownAllFits(formatMinutes(b.freeMinutes - b.neededMinutes))}',
                style: TextStyle(
                    fontSize: 12, fontWeight: FontWeight.w600, color: color),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
