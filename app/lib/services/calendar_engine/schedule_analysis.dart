import '../../models/models.dart';
import 'time_utils.dart';

/// Analyses an already-built schedule (list of DayBlocks) for properties
/// like how many times the user context-switches between actions.
class ScheduleAnalysis {
  /// Counts how many times consecutive active (non-free) blocks change
  /// `action`. Two blocks are only "consecutive" if they're adjacent in
  /// time, so blocks are sorted by start time first.
  ///
  /// FIX vs the original: the previous implementation assumed `blocks`
  /// arrived pre-sorted and counted switches over whatever order the list
  /// happened to be in. If a caller ever passes blocks out of chronological
  /// order, that produced a meaningless count instead of failing loudly.
  /// Sorting here makes the function correct regardless of caller order.
  static int countSwitches(List<DayBlock> blocks) {
    final active = blocks.where((b) => !b.isFree).toList()
      ..sort((a, b) => TimeUtils.planMinute(a.start)
          .compareTo(TimeUtils.planMinute(b.start)));

    var switches = 0;
    for (var i = 0; i < active.length - 1; i++) {
      if (active[i].action != active[i + 1].action) switches++;
    }
    return switches;
  }
}
