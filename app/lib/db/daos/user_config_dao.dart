import '../../models/models.dart';
import '../../services/calendar_engine/time_utils.dart';
import '../app_database.dart';
import '../change_tracker.dart';

class UserConfigDao {
  UserConfigDao(this._appDb);
  final AppDatabase _appDb;

  // FIX (cycle #35): the check-then-insert below used to run as two separate,
  // un-transactioned statements against `d` -- `HomeScreen`'s `IndexedStack`
  // keeps every top-level tab alive, so e.g. TodayScreen and SettingsScreen
  // both call getConfig() around the same time on a fresh install with an
  // empty `user_config` table. Two concurrent calls could each see zero rows
  // and each insert, leaving two rows with no UNIQUE constraint to stop it --
  // saveConfig/getConfig then silently diverge on which row is authoritative.
  // Wrapping the whole check-then-insert in `db.transaction` (sqflite queues
  // transactions on the same connection, so a second call's query always
  // observes the first call's insert) makes it atomic, the same fix shape
  // already applied to every other parent/child DAO write in cycles #19/#22.
  Future<UserConfig> getConfig() async {
    final d = await _appDb.db;
    final t = await ChangeTracker.instance.ready(d);
    final cfg = await d.transaction((txn) async {
      final rows = await txn.query('user_config',
          where: 'deleted = 0', orderBy: 'id ASC', limit: 1);
      if (rows.isEmpty) {
        // Stamped at time 0 so a second device's defaults never overwrite
        // the settings synced from the first one.
        const cfg = UserConfig();
        final id =
            await txn.insert('user_config', t.seed().insert(cfg.toMap()));
        return cfg.copyWith(id: id);
      }
      return UserConfig.fromMap(rows.first);
    });
    // Whether the day runs past midnight, for every time comparison.
    TimeUtils.useConfig(cfg);
    return cfg;
  }

  Future<void> saveConfig(UserConfig cfg) async {
    TimeUtils.useConfig(cfg);
    final d = await _appDb.db;
    final t = await ChangeTracker.instance.ready(d);
    if (cfg.id == null) {
      await d.insert('user_config', t.next().insert(cfg.toMap()));
    } else {
      await d.update('user_config', t.next().update(cfg.toMap()),
          where: 'id = ?', whereArgs: [cfg.id]);
    }
  }
}
