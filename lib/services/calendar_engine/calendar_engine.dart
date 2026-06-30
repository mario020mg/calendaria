import '../models/models.dart';
import 'ai_context_builder.dart';
import 'annual_event_scheduler.dart';
import 'objective_pacing.dart';
import 'plan_summary.dart';
import 'schedule_analysis.dart';
import 'time_utils.dart';

export 'ai_context_builder.dart';
export 'annual_event_scheduler.dart';
export 'objective_pacing.dart';
export 'plan_summary.dart';
export 'schedule_analysis.dart';
export 'time_utils.dart';

/// Backward-compatible facade. Prefer calling the focused classes
/// (`AiContextBuilder`, `AnnualEventScheduler`, `ObjectivePacing`,
/// `ScheduleAnalysis`, `PlanSummary`, `TimeUtils`) directly in new code —
/// this exists only so existing `CalendarEngine.xxx(...)` call sites don't
/// all need to be updated in the same commit as this refactor.
///
/// Delete once call sites have migrated.
@Deprecated('Use AiContextBuilder / AnnualEventScheduler / ObjectivePacing / '
    'ScheduleAnalysis / PlanSummary / TimeUtils instead.')
class CalendarEngine {
  static int usableMinutes(UserConfig cfg) => TimeUtils.usableMinutes(cfg);

  static (int min, int max) targetActiveMinutes(
          UserConfig cfg, ActivationLevel level) =>
      TimeUtils.targetActiveMinutes(cfg, level);

  static List<AnnualEvent> eventsOnDate(List<AnnualEvent> events, DateTime d) =>
      AnnualEventScheduler.eventsOnDate(events, d);

  static List<({AnnualEvent event, int daysUntil})> eventsInPrepWindow(
          List<AnnualEvent> events, DateTime d) =>
      AnnualEventScheduler.eventsInPrepWindow(events, d);

  static ActivationLevel? computeForcedMin(
          List<AnnualEvent> events, DateTime d) =>
      AnnualEventScheduler.computeForcedMin(events, d);

  static int countSwitches(List<DayBlock> blocks) =>
      ScheduleAnalysis.countSwitches(blocks);

  static Map<String, int> allocateMinutesToIndicators(
          List<Objective> objectives, DateTime today, int availableMinutes) =>
      ObjectivePacing.allocateMinutesToIndicators(
          objectives, today, availableMinutes);

  static int recommendedMinutesToday(
          List<Objective> objectives, DateTime today) =>
      ObjectivePacing.recommendedMinutesToday(objectives, today);

  static Map<String, dynamic> buildContext({
    required DateTime date,
    required ActivationLevel activation,
    required UserConfig cfg,
    required List<AnnualEvent> events,
    required List<Objective> objectives,
    WeekTemplate? template,
    String? userPrompt,
    List<DayPlan> recentPlans = const [],
  }) =>
      AiContextBuilder.buildContext(
        date: date,
        activation: activation,
        cfg: cfg,
        events: events,
        objectives: objectives,
        template: template,
        userPrompt: userPrompt,
        recentPlans: recentPlans,
      );
}
