import 'app_database.dart';
import 'daos/annual_event_dao.dart';
import 'daos/calendar_sync_event_dao.dart';
import 'daos/day_plan_dao.dart';
import 'daos/objective_dao.dart';
import 'daos/user_config_dao.dart';
import 'daos/week_template_dao.dart';

/// Single entry point that wires up the DB connection and all DAOs.
///
/// If you'd rather not touch call sites across the app, import this file
/// and use `Repository.instance.userConfig`, `Repository.instance.dayPlan`,
/// etc. Otherwise, inject the individual DAOs directly wherever they're used.
class Repository {
  Repository._()
      : userConfig = UserConfigDao(AppDatabase.instance),
        weekTemplate = WeekTemplateDao(AppDatabase.instance),
        annualEvent = AnnualEventDao(AppDatabase.instance),
        objective = ObjectiveDao(AppDatabase.instance),
        dayPlan = DayPlanDao(AppDatabase.instance),
        calendarSyncEvents = CalendarSyncEventDao(AppDatabase.instance);

  static final Repository instance = Repository._();

  final UserConfigDao userConfig;
  final WeekTemplateDao weekTemplate;
  final AnnualEventDao annualEvent;
  final ObjectiveDao objective;
  final DayPlanDao dayPlan;
  final CalendarSyncEventDao calendarSyncEvents;
}
