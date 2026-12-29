import 'package:sqflite/sqflite.dart';

import '../models/goal_palette.dart';
import 'change_tracker.dart';
import 'db_factory.dart';

/// Owns the single sqflite [Database] connection and the schema definition.
/// Entity-specific read/write logic lives in the `daos/` folder — this class
/// should stay limited to connection setup and table creation.
class AppDatabase {
  static final AppDatabase instance = AppDatabase._();
  static Database? _db;
  AppDatabase._();

  Future<Database> get db async => _db ??= await _init();

  /// Sets up the platform's SQLite (see [initDatabaseFactory]: plain
  /// `sqflite` on Android/iOS, `sqflite_common_ffi` on desktop,
  /// `sqflite_common_ffi_web` on web). `main` calls it before anything
  /// else; [_init] calls it again in case nothing did.
  static void initFactory() => initDatabaseFactory();

  Future<Database> _init() async {
    initFactory();
    final path = await databasePath('ai_calendar.db');
    // Es buena práctica activar las Foreign Keys en SQLite
    return openDatabase(
      path,
      version: 22,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
      onConfigure: (db) async => await db.execute('PRAGMA foreign_keys = ON;'),
    );
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      // v2: day blocks link to the indicator they work on and its reps.
      // No foreign key: editing an objective re-inserts its metrics under
      // new ids, and that must not delete today's blocks.
      await db.execute('ALTER TABLE day_blocks ADD COLUMN metric_id INTEGER');
      await db.execute('ALTER TABLE day_blocks ADD COLUMN reps REAL');
    }
    if (oldVersion < 3) {
      // v3: optional event duration, and the step-by-step budget each plan
      // was built from (JSON, see PlanBreakdown).
      await db.execute(
          'ALTER TABLE annual_events ADD COLUMN duration_minutes INTEGER');
      await db.execute('ALTER TABLE day_plans ADD COLUMN breakdown TEXT');
    }
    if (oldVersion < 4) {
      // v4: step-by-step objectives (see Objective.sequential).
      await db.execute('ALTER TABLE Objectives '
          'ADD COLUMN sequential INTEGER NOT NULL DEFAULT 0');
    }
    if (oldVersion < 5) {
      // v5: events can take a whole part of the day (see EventSlot).
      await db.execute('ALTER TABLE annual_events ADD COLUMN slot TEXT');
    }
    if (oldVersion < 6) {
      // v6: one-off events with a year (see AnnualEvent.year); null = annual.
      await db.execute('ALTER TABLE annual_events ADD COLUMN year INTEGER');
    }
    if (oldVersion < 7) {
      // v7: most reps of an indicator one day may hold (see
      // Metric.maxRepsPerDay); null = no limit.
      await db.execute('ALTER TABLE metrics ADD COLUMN max_reps_per_day REAL');
    }
    if (oldVersion < 8) {
      // v8: wake-up time and bedtime (see UserConfig.wakeTime); null = the
      // usable window's ends.
      await db.execute('ALTER TABLE user_config ADD COLUMN wake_time TEXT');
      await db.execute('ALTER TABLE user_config ADD COLUMN bed_time TEXT');
    }
    if (oldVersion < 9) {
      // v9: device-calendar events written for each plan day (see
      // CalendarSyncEventDao), so saving the day again replaces them.
      await _createCalendarSyncEvents(db);
    }
    if (oldVersion < 10) {
      // v10: change tracking for sync (see ChangeTracker).
      await _addSyncColumns(db);
    }
    if (oldVersion < 11) {
      // v11: whether a finished objective reached its goal (see
      // Objective.outcome).
      await db.execute('ALTER TABLE Objectives ADD COLUMN outcome TEXT');
      await db.execute('ALTER TABLE Objectives ADD COLUMN outcome_note TEXT');
    }
    if (oldVersion < 12) {
      // v12: reps get quicker with practice (see Metric.learningRate).
      await db.execute('ALTER TABLE metrics '
          'ADD COLUMN learning_rate REAL NOT NULL DEFAULT 0');
    }
    if (oldVersion < 13) {
      // v13: practice level, which fades on days without practice (see
      // Metric.practice). Null until the first rep is logged = current.
      await db.execute('ALTER TABLE metrics ADD COLUMN practice REAL');
      await db.execute('ALTER TABLE metrics ADD COLUMN last_practiced TEXT');
    }
    if (oldVersion < 14) {
      // v14: a plan remembers the template and instructions it was made
      // with (see DayPlan.templateId); logged reps are kept one by one
      // (rep_log, see ObjectiveDao.addIndicatorProgress) so two devices'
      // reps add up when they sync; and blocks left pointing at an
      // indicator that an edit replaced are linked to its replacement.
      await db.execute('ALTER TABLE day_plans ADD COLUMN template_id INTEGER');
      await db.execute('ALTER TABLE day_plans ADD COLUMN user_prompt TEXT');
      await db.execute('ALTER TABLE metrics ADD COLUMN current_base REAL');
      await db.execute('UPDATE metrics SET current_base = current');
      await _createRepLog(db);
      await _addSyncColumnsTo(db, 'rep_log');
      await _relinkOrphanBlocks(db);
    }
    if (oldVersion < 15) {
      // v15: a past block can be answered as partly done (reps entered) or
      // skipped, not just done (see DayBlock.doneReps).
      await db.execute('ALTER TABLE day_blocks ADD COLUMN done_reps REAL');
      await db.execute('ALTER TABLE day_blocks '
          'ADD COLUMN is_skipped INTEGER NOT NULL DEFAULT 0');
    }
    if (oldVersion < 16) {
      // v16: the hours an indicator may be placed in (see Metric.timeFrom);
      // null = any time.
      await db.execute('ALTER TABLE metrics ADD COLUMN time_from TEXT');
      await db.execute('ALTER TABLE metrics ADD COLUMN time_to TEXT');
    }
    if (oldVersion < 17) {
      // v17: indicators the plan tries to finish first (see
      // Metric.isPriority).
      await db.execute('ALTER TABLE metrics '
          'ADD COLUMN is_priority INTEGER NOT NULL DEFAULT 0');
    }
    if (oldVersion < 18) {
      // v18: each goal has a color (see Objective.color). Existing goals get
      // distinct palette colors, in creation order.
      await db.execute('ALTER TABLE Objectives '
          'ADD COLUMN color INTEGER NOT NULL DEFAULT ${kGoalPalette.first}');
      final rows = await db.query('Objectives', columns: ['id'], orderBy: 'id');
      final used = <int>[];
      for (final r in rows) {
        final c = nextGoalColor(used);
        used.add(c);
        await db.update('Objectives', {'color': c},
            where: 'id = ?', whereArgs: [r['id']]);
      }
    }
    if (oldVersion < 19) {
      // v19: new plans can repeat the last similar day (see
      // UserConfig.sameDayEveryDay).
      await db.execute('ALTER TABLE user_config '
          'ADD COLUMN same_day_every_day INTEGER NOT NULL DEFAULT 0');
    }
    if (oldVersion < 20) {
      // v20: the steps along each indicator's branch of the goal tree (see
      // Metric.milestones), as JSON; null = none.
      await db.execute('ALTER TABLE metrics ADD COLUMN milestones TEXT');
    }
    if (oldVersion < 21) {
      // v21: the joins of the goal tree each indicator's root runs into
      // (see Metric.groups), as JSON; null = straight to the goal.
      await db.execute('ALTER TABLE metrics ADD COLUMN groups TEXT');
    }
    if (oldVersion < 22) {
      // v22: the branches each indicator waits for (see Metric.needs), as
      // JSON; null = none.
      await db.execute('ALTER TABLE metrics ADD COLUMN needs TEXT');
    }
  }

  /// Logged reps, one row per tick or untick (see
  /// ObjectiveDao.addIndicatorProgress). A metric's `current` is its
  /// `current_base` plus the sum of its rows here.
  Future<void> _createRepLog(Database db) => db.execute('''
      CREATE TABLE rep_log (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        metric_id INTEGER NOT NULL,
        delta REAL NOT NULL,
        day TEXT NOT NULL,
        FOREIGN KEY (metric_id) REFERENCES metrics(id) ON DELETE CASCADE
      )
    ''');

  /// Before v14, editing a goal replaced its indicators with new rows, and
  /// day blocks kept the old (deleted) ids, so ticking them did nothing.
  /// Points each such block at the live indicator of the same goal with the
  /// same name.
  Future<void> _relinkOrphanBlocks(Database db) async {
    final deviceId = await ChangeTracker.instance.deviceId();
    final now = DateTime.now().millisecondsSinceEpoch;
    await db.rawUpdate('''
      UPDATE day_blocks SET
        metric_id = (
          SELECT live.id FROM metrics old
          JOIN metrics live ON live.Objective_id = old.Objective_id
            AND live.name = old.name AND live.deleted = 0
          WHERE old.id = day_blocks.metric_id
          ORDER BY live.id DESC LIMIT 1),
        updated_at = ?, device_id = ?
      WHERE deleted = 0 AND metric_id IN (SELECT id FROM metrics WHERE deleted = 1)
        AND EXISTS (
          SELECT 1 FROM metrics old
          JOIN metrics live ON live.Objective_id = old.Objective_id
            AND live.name = old.name AND live.deleted = 0
          WHERE old.id = day_blocks.metric_id)
    ''', [now, deviceId]);
  }

  /// Gives every synced table a globally unique `uid`, `updated_at` (epoch
  /// ms), `device_id` and a `deleted` tombstone flag. Rows that already
  /// exist get a random uid and are stamped as written now by this device,
  /// so the first sync uploads them.
  Future<void> _addSyncColumns(Database db) async {
    // rep_log came later (v14) with its own call.
    for (final t in syncedTables) {
      if (t.name == 'rep_log') continue;
      await _addSyncColumnsTo(db, t.name);
    }
  }

  Future<void> _addSyncColumnsTo(Database db, String name) async {
    final deviceId = await ChangeTracker.instance.deviceId();
    final now = DateTime.now().millisecondsSinceEpoch;
    await db.execute('ALTER TABLE $name ADD COLUMN uid TEXT');
    await db.execute(
        'ALTER TABLE $name ADD COLUMN updated_at INTEGER NOT NULL DEFAULT 0');
    await db.execute('ALTER TABLE $name ADD COLUMN device_id TEXT');
    await db.execute(
        'ALTER TABLE $name ADD COLUMN deleted INTEGER NOT NULL DEFAULT 0');
    await db.rawUpdate(
      'UPDATE $name SET uid = lower(hex(randomblob(16))), '
      'updated_at = ?, device_id = ?',
      [now, deviceId],
    );
    await db.execute(
        'CREATE UNIQUE INDEX idx_${name.toLowerCase()}_uid ON $name(uid)');
    await db.execute('CREATE INDEX idx_${name.toLowerCase()}_updated_at '
        'ON $name(updated_at)');
  }

  Future<void> _createCalendarSyncEvents(Database db) => db.execute('''
      CREATE TABLE calendar_sync_events (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        target_date TEXT NOT NULL,
        calendar_id TEXT NOT NULL,
        event_id TEXT NOT NULL
      )
    ''');

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE user_config (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        wake_time TEXT,
        bed_time TEXT,
        usable_start TEXT NOT NULL,
        usable_end TEXT NOT NULL,
        max_context_switches INTEGER NOT NULL,
        default_activation TEXT NOT NULL,
        transition_buffer_minutes INTEGER NOT NULL,
        energy_peak_start TEXT NOT NULL,
        energy_peak_end TEXT NOT NULL,
        energy_valley_start TEXT NOT NULL,
        energy_valley_end TEXT NOT NULL,
        ai_provider TEXT NOT NULL,
        ai_model TEXT NOT NULL,
        same_day_every_day INTEGER NOT NULL DEFAULT 0
      )
    ''');

    await db.execute('''
      CREATE TABLE week_templates (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL UNIQUE
      )
    ''');

    await db.execute('''
      CREATE TABLE template_blocks (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        template_id INTEGER NOT NULL,
        day_of_week INTEGER NOT NULL,
        start TEXT NOT NULL,
        end TEXT NOT NULL,
        action TEXT NOT NULL,
        description TEXT,
        priority INTEGER NOT NULL DEFAULT 2,
        is_free INTEGER NOT NULL DEFAULT 0,
        FOREIGN KEY (template_id) REFERENCES week_templates(id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE annual_events (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        month INTEGER NOT NULL,
        day INTEGER NOT NULL,
        prep_days INTEGER NOT NULL DEFAULT 0,
        notes TEXT,
        min_activation TEXT,
        duration_minutes INTEGER,
        slot TEXT,
        year INTEGER
      )
    ''');

    await db.execute('''
      CREATE TABLE post_event_actions (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        event_id INTEGER NOT NULL,
        description TEXT NOT NULL,
        deadline_hours REAL NOT NULL DEFAULT 24,
        action_type TEXT NOT NULL,
        FOREIGN KEY (event_id) REFERENCES annual_events(id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE Objectives (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        description TEXT,
        unit TEXT NOT NULL,
        goal REAL NOT NULL,
        deadline TEXT NOT NULL,
        sequential INTEGER NOT NULL DEFAULT 0,
        outcome TEXT,
        outcome_note TEXT,
        color INTEGER NOT NULL DEFAULT ${kGoalPalette.first}
      )
    ''');

    await db.execute('''
      CREATE TABLE Objective_entries (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        Objective_id INTEGER NOT NULL,
        date TEXT NOT NULL,
        value REAL NOT NULL,
        note TEXT,
        FOREIGN KEY (Objective_id) REFERENCES Objectives(id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE day_plans (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        target_date TEXT NOT NULL UNIQUE,
        activation_level TEXT NOT NULL,
        context_switches INTEGER NOT NULL DEFAULT 0,
        ai_reasoning TEXT,
        warnings TEXT,
        breakdown TEXT,
        template_id INTEGER,
        user_prompt TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE day_blocks (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        plan_id INTEGER NOT NULL,
        start TEXT NOT NULL,
        end TEXT NOT NULL,
        action TEXT NOT NULL,
        description TEXT,
        priority INTEGER NOT NULL DEFAULT 2,
        origin TEXT NOT NULL DEFAULT 'ai',
        is_free INTEGER NOT NULL DEFAULT 0,
        is_done INTEGER NOT NULL DEFAULT 0,
        metric_id INTEGER,
        reps REAL,
        done_reps REAL,
        is_skipped INTEGER NOT NULL DEFAULT 0,
        FOREIGN KEY (plan_id) REFERENCES day_plans(id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE metrics (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        Objective_id INTEGER NOT NULL,
        name TEXT NOT NULL,
        unit TEXT NOT NULL,
        action_description TEXT NOT NULL,
        target REAL NOT NULL,
        current REAL NOT NULL,
        start_date TEXT NOT NULL,
        deadline TEXT NOT NULL,
        timePerAction REAL NOT NULL,
        max_reps_per_day REAL,
        learning_rate REAL NOT NULL DEFAULT 0,
        practice REAL,
        last_practiced TEXT,
        current_base REAL,
        time_from TEXT,
        time_to TEXT,
        is_priority INTEGER NOT NULL DEFAULT 0,
        milestones TEXT,
        groups TEXT,
        needs TEXT,
        FOREIGN KEY (Objective_id) REFERENCES Objectives(id) ON DELETE CASCADE
      )
    ''');

    await _createCalendarSyncEvents(db);
    await _createRepLog(db);
    await _addSyncColumns(db);
    await _addSyncColumnsTo(db, 'rep_log');
  }
}
