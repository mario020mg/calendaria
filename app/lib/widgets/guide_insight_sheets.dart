import 'package:flutter/material.dart';

import '../db/repository.dart';
import '../l10n/l10n.dart';
import '../services/calendar_engine/objective_difficulty.dart';
import '../theme/app_theme.dart';
import '../utils/duration_format.dart';
import 'difficulty_card.dart';

/// What the user's setup means for them, in the numbers the day plans use
/// (see [ObjectiveDifficulty]): free time per weekday ([FreeTimeBars], on
/// the introduction's week page) and, on the guide's "Siguiente" after the
/// objectives, whether they fit in it ([showFitSheet]).

/// Free minutes of each weekday (0 = Monday), from the usable hours and the
/// fixed week only: a typical week shouldn't depend on this week's
/// birthdays.
Future<List<int>> freeMinutesByWeekday() async {
  final repo = Repository.instance;
  final cfg = await repo.userConfig.getConfig();
  final templates = await repo.weekTemplate.getTemplates();
  // 2024-01-01 was a Monday.
  return [
    for (var dow = 0; dow < 7; dow++)
      ObjectiveDifficulty.freeMinutesOn(DateTime(2024, 1, 1 + dow),
          cfg: cfg, templates: templates, events: const []),
  ];
}

Future<T?> _sheet<T>(
        BuildContext context, List<Widget> Function(BuildContext) children) =>
    showModalBottomSheet<T>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: children(ctx),
          ),
        ),
      ),
    );

/// One bar per weekday for [free] (from [freeMinutesByWeekday]), the
/// longest for the freest day, with its free time at the end.
class FreeTimeBars extends StatelessWidget {
  final List<int> free;
  const FreeTimeBars({super.key, required this.free});

  @override
  Widget build(BuildContext context) {
    final most = free.fold(1, (s, m) => m > s ? m : s);
    return Column(children: [
      for (var dow = 0; dow < free.length; dow++)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 3),
          child: Row(children: [
            SizedBox(width: 44, child: Text(weekdayShort(context, dow))),
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: free[dow] / most,
                  minHeight: 10,
                  color: AppColors.teal,
                  backgroundColor: AppColors.surfaceHigh,
                ),
              ),
            ),
            SizedBox(
              width: 72,
              child: Text(formatMinutes(free[dow]),
                  textAlign: TextAlign.end,
                  style: const TextStyle(color: AppColors.onSurface)),
            ),
          ]),
        ),
    ]);
  }
}

/// After the objectives: whether they fit in the free time, with the
/// difficulty card's numbers. True to go on to the next step, false to stay
/// and change the objectives. Goes on without asking when there is nothing
/// to judge (no work left) or the data can't load.
Future<bool> showFitSheet(BuildContext context) async {
  final DifficultyReport? report;
  try {
    final repo = Repository.instance;
    report = ObjectiveDifficulty.assess(
      objectives: await repo.objective.getObjectives(),
      cfg: await repo.userConfig.getConfig(),
      templates: await repo.weekTemplate.getTemplates(),
      events: await repo.annualEvent.getEvents(),
      today: DateTime.now(),
    );
  } catch (e) {
    debugPrint('showFitSheet failed: $e');
    return true;
  }
  if (report == null || !context.mounted) return true;
  final r = report;
  final l = context.l10n;
  final (icon, verdict) = switch (r.level) {
    DifficultyLevel.easy || DifficultyLevel.moderate => (
        Icons.check_circle_outline,
        l.guideFitFits
      ),
    DifficultyLevel.hard || DifficultyLevel.veryHard => (
        Icons.warning_amber_rounded,
        l.guideFitTight
      ),
    DifficultyLevel.unreachable => (Icons.error_outline, l.guideFitNoFit),
  };
  final fits = r.level != DifficultyLevel.unreachable;
  final go = await _sheet<bool>(
    context,
    (ctx) => [
      Text(l.guideFitTitle,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      const SizedBox(height: 12),
      Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(icon, color: DifficultyCard.colorFor(ctx, r.level)),
        const SizedBox(width: 10),
        Expanded(
            child: Text(verdict,
                style: const TextStyle(color: AppColors.onBg, fontSize: 15))),
      ]),
      const SizedBox(height: 8),
      DifficultyCard(report: r),
      const SizedBox(height: 16),
      if (fits)
        FilledButton(
          onPressed: () => Navigator.pop(ctx, true),
          child: Text(l.onboardingNext),
        )
      else ...[
        FilledButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: Text(l.guideFitReview),
        ),
        TextButton(
          onPressed: () => Navigator.pop(ctx, true),
          child: Text(l.guideContinueAnyway),
        ),
      ],
    ],
  );
  // Closing the sheet by dragging means "not yet" only when it doesn't fit.
  return go ?? fits;
}
