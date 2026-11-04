// Upgrading a v13 database (before indicators kept their ids on edit).
import 'dart:ffi' show DynamicLibrary;
import 'dart:io';

import 'package:ai_calendar/db/app_database.dart';
import 'package:ai_calendar/db/repository.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
// ignore: depend_on_referenced_packages
import 'package:sqlite3/open.dart';

const _sync = 'uid TEXT, updated_at INTEGER NOT NULL DEFAULT 0, '
    'device_id TEXT, deleted INTEGER NOT NULL DEFAULT 0';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final dir = Directory.systemTemp.createTempSync('duastella_upgrade_test');
  SharedPreferences.setMockInitialValues({});
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/path_provider'),
          (_) async => dir.path);
  AppDatabase.initFactory();
  databaseFactory = createDatabaseFactoryFfi(
    noIsolate: true,
    ffiInit: () => open.overrideFor(OperatingSystem.linux, () {
      try {
        return DynamicLibrary.open('libsqlite3.so');
      } catch (_) {
        return DynamicLibrary.open('libsqlite3.so.0');
      }
    }),
  );

  test('v13 → v14 keeps the data and relinks blocks to edited indicators',
      () async {
    // A v13 database where a goal was edited the old way: indicator 1 was
    // tombstoned and re-created as 2, and today's block still says 1.
    final path = p.join(dir.path, 'ai_calendar.db');
    final old = await databaseFactory.openDatabase(path,
        options: OpenDatabaseOptions(
          version: 13,
          onCreate: (db, _) async {
            // Tables the upgrade doesn't touch, as far as the app reads them.
            for (final t in [
              'user_config (id INTEGER PRIMARY KEY, wake_time TEXT, '
                  'bed_time TEXT, usable_start TEXT NOT NULL, '
                  'usable_end TEXT NOT NULL, max_context_switches INTEGER '
                  'NOT NULL, default_activation TEXT NOT NULL, '
                  'transition_buffer_minutes INTEGER NOT NULL, '
                  'energy_peak_start TEXT NOT NULL, energy_peak_end TEXT '
                  'NOT NULL, energy_valley_start TEXT NOT NULL, '
                  'energy_valley_end TEXT NOT NULL, ai_provider TEXT NOT '
                  'NULL, ai_model TEXT NOT NULL',
              'week_templates (id INTEGER PRIMARY KEY, name TEXT',
              'template_blocks (id INTEGER PRIMARY KEY, template_id INTEGER',
              'annual_events (id INTEGER PRIMARY KEY',
              'post_event_actions (id INTEGER PRIMARY KEY, event_id INTEGER',
              'Objective_entries (id INTEGER PRIMARY KEY, Objective_id '
                  'INTEGER, date TEXT, value REAL, note TEXT',
            ]) {
              await db.execute('CREATE TABLE $t, $_sync)');
            }
            await db.execute('CREATE TABLE Objectives (id INTEGER PRIMARY KEY '
                'AUTOINCREMENT, name TEXT NOT NULL, description TEXT, '
                'unit TEXT NOT NULL, goal REAL NOT NULL, deadline TEXT NOT '
                'NULL, sequential INTEGER NOT NULL DEFAULT 0, outcome TEXT, '
                'outcome_note TEXT, $_sync)');
            await db.execute('CREATE TABLE metrics (id INTEGER PRIMARY KEY '
                'AUTOINCREMENT, Objective_id INTEGER NOT NULL, name TEXT NOT '
                'NULL, unit TEXT NOT NULL, action_description TEXT NOT NULL, '
                'target REAL NOT NULL, current REAL NOT NULL, start_date TEXT '
                'NOT NULL, deadline TEXT NOT NULL, timePerAction REAL NOT '
                'NULL, max_reps_per_day REAL, learning_rate REAL NOT NULL '
                'DEFAULT 0, practice REAL, last_practiced TEXT, $_sync)');
            await db.execute('CREATE TABLE day_plans (id INTEGER PRIMARY KEY '
                'AUTOINCREMENT, target_date TEXT NOT NULL UNIQUE, '
                'activation_level TEXT NOT NULL, context_switches INTEGER NOT '
                'NULL DEFAULT 0, ai_reasoning TEXT, warnings TEXT, breakdown '
                'TEXT, $_sync)');
            await db.execute('CREATE TABLE day_blocks (id INTEGER PRIMARY KEY '
                'AUTOINCREMENT, plan_id INTEGER NOT NULL, start TEXT NOT '
                'NULL, end TEXT NOT NULL, action TEXT NOT NULL, description '
                'TEXT, priority INTEGER NOT NULL DEFAULT 2, origin TEXT NOT '
                "NULL DEFAULT 'ai', is_free INTEGER NOT NULL DEFAULT 0, "
                'is_done INTEGER NOT NULL DEFAULT 0, metric_id INTEGER, reps '
                'REAL, $_sync)');
          },
        ));
    final today = DateTime.now().toIso8601String().substring(0, 10);
    await old.insert('Objectives', {
      'id': 1, 'name': 'Gym', 'unit': 'reps', 'goal': 100,
      'deadline': '2030-01-01', 'uid': 'o1', //
    });
    Map<String, Object?> metric(int id, int deleted, double current) => {
          'id': id, 'Objective_id': 1, 'name': 'Shoulder', 'unit': 'reps',
          'action_description': 'Shoulder press', 'target': 100,
          'current': current, 'start_date': '2026-01-01',
          'deadline': '2030-01-01', 'timePerAction': 10, 'uid': 'm$id',
          'deleted': deleted, //
        };
    await old.insert('metrics', metric(1, 1, 6));
    await old.insert('metrics', metric(2, 0, 6));
    await old.insert('day_plans', {
      'id': 1, 'target_date': today, 'activation_level': 'normal',
      'warnings': 'one||two', 'uid': 'p1', //
    });
    await old.insert('day_blocks', {
      'plan_id': 1, 'start': '09:00', 'end': '09:30', 'action': 'exercise',
      'description': 'Shoulder', 'origin': 'indicator', 'metric_id': 1,
      'reps': 3, 'uid': 'b1', //
    });
    await old.close();

    // Opening it as the app does runs the upgrade.
    final repo = Repository.instance;
    final plan = (await repo.dayPlan.getPlanForDate(DateTime.now()))!;
    expect(plan.warnings, ['one', 'two']);
    expect(plan.templateId, isNull);
    final block = plan.blocks.single;
    expect(block.metricId, 2);

    // Ticking it now counts, on top of the 6 already there.
    expect(await repo.dayPlan.setBlockDone(block.id!, true), isTrue);
    final m = (await repo.objective.getObjectives()).single.metrics.single;
    expect(m.id, 2);
    expect(m.current, 9);

    // The upgrade added the indicator's hours (v16): none yet, and they save.
    expect(m.timeFrom, isNull);
    expect(m.timeTo, isNull);
    final objective = (await repo.objective.getObjectives()).single;
    await repo.objective.updateObjectiveWithIndicators(objective, [
      (
        metric: m.copyWith(
            timeFrom: '08:00', timeTo: '09:30', isPriority: true),
        setCurrent: false,
        setPractice: false,
      ),
    ]);
    final saved = (await repo.objective.getObjectives()).single.metrics.single;
    expect(saved.id, 2);
    expect(saved.timeFrom, '08:00');
    expect(saved.timeTo, '09:30');
    expect(m.isPriority, isFalse); // v17's default
    expect(saved.isPriority, isTrue);

    // v19: "same day every day" is off by default, saves, and repeats the
    // latest earlier plan with indicator blocks.
    final cfg = await repo.userConfig.getConfig();
    expect(cfg.sameDayEveryDay, isFalse);
    await repo.userConfig.saveConfig(cfg.copyWith(sameDayEveryDay: true));
    expect((await repo.userConfig.getConfig()).sameDayEveryDay, isTrue);
    final now = DateTime.now();
    final tomorrow = DateTime(now.year, now.month, now.day + 1);
    final same = await repo.dayPlan.getSameDayReference(tomorrow, null);
    expect(same?.id, plan.id);
    // No plan with that template: any template will do.
    final other = await repo.dayPlan.getSameDayReference(tomorrow, 99);
    expect(other?.id, plan.id);
    // Never the day itself.
    expect(await repo.dayPlan.getSameDayReference(now, null), isNull);
  });
}
