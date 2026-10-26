import 'package:flutter/material.dart';

import '../db/repository.dart';

/// Marks block [blockId] of [day]'s plan done, with the same database
/// write as ticking it on Hoy (`DayPlanDao.setBlockDone`): in one
/// transaction the block is saved done and, for today's plan, its reps are
/// added to its indicator (counted in the practice level too), so the
/// goal's progress moves with them; then its reminders are cancelled and
/// the widgets refreshed.
///
/// Needs no UI or `BuildContext`, so it runs from the background: the
/// coach's "Done" notification button (`PlanNotifications`) and the Today
/// widget's "Done" button (`runTodayWidgetDone`). Returns whether the block
/// was marked now: false when it is gone, already done (so pressing "Done"
/// on the widget and the notification at once counts the reps once), or a
/// write failed. Never throws. [day] only names the plan the button was
/// shown for; the block id alone says which block it is.
Future<bool> markBlockDone(int blockId, DateTime day) async {
  try {
    return await Repository.instance.dayPlan.setBlockDone(blockId, true);
  } catch (e) {
    debugPrint('markBlockDone ($day) failed: $e');
    return false;
  }
}
