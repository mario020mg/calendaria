import 'package:flutter/material.dart';

import '../db/repository.dart';
import '../models/models.dart';

/// Marks block [blockId] of [day]'s plan done, with the same database
/// writes as ticking it on Hoy: the block is saved done
/// (`DayPlanDao.setBlockDone`, which cancels its reminders and refreshes
/// the Today widget) and, for today, its reps are added to its indicator
/// (`ObjectiveDao.addIndicatorProgress`, which also counts them in the
/// practice level), so the goal's progress moves with them.
///
/// Needs no UI or `BuildContext`, so it runs from the background: the
/// coach's "Done" notification button (`PlanNotifications`) and the Today
/// widget's "Done" button (`runTodayWidgetDone`). Returns whether the block
/// was marked now: false when it is gone, already done, or a write failed.
/// Never throws.
Future<bool> markBlockDone(int blockId, DateTime day) async {
  try {
    final repo = Repository.instance;
    final plan = await repo.dayPlan.getPlanForDate(day);
    DayBlock? block;
    for (final b in plan?.blocks ?? const <DayBlock>[]) {
      if (b.id == blockId) block = b;
    }
    if (block == null || block.isDone) return false;
    await repo.dayPlan.setBlockDone(blockId, true);
    final metricId = block.metricId;
    final reps = block.reps;
    // Only today's work counts, as on Hoy.
    if (metricId != null &&
        reps != null &&
        DateUtils.isSameDay(day, DateTime.now())) {
      await repo.objective.addIndicatorProgress(metricId, reps);
    }
    return true;
  } catch (e) {
    debugPrint('markBlockDone failed: $e');
    return false;
  }
}
