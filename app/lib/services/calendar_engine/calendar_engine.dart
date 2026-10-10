/// Barrel export for the focused scheduling classes in this folder
/// (`AiContextBuilder`, `AnnualEventScheduler`, `ObjectiveDifficulty`,
/// `ObjectivePacing`,
/// `ScheduleAnalysis`, `PlanSummary`, `TimeUtils`) so call sites can import
/// this single file instead of each one individually.
///
/// This used to also define a `@Deprecated CalendarEngine` backward-compat
/// facade class; that has been removed now that its only call sites
/// (`ai_service.dart`) migrated to calling `ScheduleAnalysis.countSwitches`
/// directly.
library;

export 'ai_context_builder.dart';
export 'annual_event_scheduler.dart';
export 'objective_difficulty.dart';
export 'objective_pacing.dart';
export 'plan_summary.dart';
export 'schedule_analysis.dart';
export 'time_utils.dart';
