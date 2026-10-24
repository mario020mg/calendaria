import 'package:sqflite/sqflite.dart';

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
      version: 13,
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
  }

  /// Gives every synced table a globally unique `uid`, `updated_at` (epoch
  /// ms), `device_id` and a `deleted` tombstone flag. Rows that already
  /// exist get a random uid and are stamped as written now by this device,
  /// so the first sync uploads them.
  Future<void> _addSyncColumns(Database db) async {
    final deviceId = await ChangeTracker.instance.deviceId();
    final now = DateTime.now().millisecondsSinceEpoch;
    for (final t in syncedTables) {
      final name = t.name;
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
        ai_model TEXT NOT NULL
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
        outcome_note TEXT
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
        breakdown TEXT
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
        FOREIGN KEY (Objective_id) REFERENCES Objectives(id) ON DELETE CASCADE
      )
    ''');

    await _createCalendarSyncEvents(db);
    await _addSyncColumns(db);
  }
}
