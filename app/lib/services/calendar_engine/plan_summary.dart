import '../../models/models.dart';
import 'time_utils.dart';

/// Reduces full `DayPlan`s into compact summaries (active minutes per
/// action) for feeding recent history into the AI context.
class PlanSummary {
  static List<Map<String, dynamic>> summariseRecentPlans(List<DayPlan> plans) =>
      plans.map((p) {
        final actionMinutes = <String, int>{};
        for (final b in p.blocks.where((b) => !b.isFree)) {
          actionMinutes[b.action.name] =
              (actionMinutes[b.action.name] ?? 0) + b.durationMinutes;
        }
        return {
          'date': TimeUtils.dateOnly(p.targetDate),
          'activation': p.activationLevel.name,
          'active_minutes': actionMinutes.values.fold(0, (s, v) => s + v),
          'action_minutes': actionMinutes,
        };
      }).toList();
}
