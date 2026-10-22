import 'app_database.dart';
import 'change_tracker.dart';
import 'daos/annual_event_dao.dart';
import 'daos/calendar_sync_event_dao.dart';
import 'daos/day_plan_dao.dart';
import 'daos/objective_dao.dart';
import 'daos/sync_dao.dart';
import 'daos/user_config_dao.dart';
import 'daos/week_template_dao.dart';

export 'daos/sync_dao.dart' show SyncChange;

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
        calendarSyncEvents = CalendarSyncEventDao(AppDatabase.instance),
        _sync = SyncDao(AppDatabase.instance);

  static final Repository instance = Repository._();

  final UserConfigDao userConfig;
  final WeekTemplateDao weekTemplate;
  final AnnualEventDao annualEvent;
  final ObjectiveDao objective;
  final DayPlanDao dayPlan;
  final CalendarSyncEventDao calendarSyncEvents;
  final SyncDao _sync;

  /// Fires after every local write to a synced table (each DAO save stamps
  /// its rows through `ChangeTracker.next`). `SyncService` listens to push
  /// the change; the event comes before the write commits, so wait a moment
  /// before reading it.
  Stream<void> get localWrites => ChangeTracker.instance.writes;

  /// Every synced row (tombstones included) written after [cursor] (epoch
  /// ms), oldest first; the last one's `updatedAt` is the next cursor. With
  /// [localOnly], only this device's own writes (what still needs pushing).
  Future<List<SyncChange>> changesSince(int cursor, {bool localOnly = false}) =>
      _sync.changesSince(cursor, localOnly: localOnly);

  /// Merges changes pulled from other devices, last writer wins by
  /// `updatedAt`. Returns how many were applied.
  Future<int> applyRemoteChanges(List<SyncChange> changes) =>
      _sync.applyRemoteChanges(changes);
}
