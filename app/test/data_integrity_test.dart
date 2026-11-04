// The database writes behind ticking blocks, editing goals and syncing,
// against a real SQLite database (sqflite_common_ffi).
import 'dart:ffi' show DynamicLibrary;
import 'dart:io';

import 'package:ai_calendar/db/app_database.dart';
import 'package:ai_calendar/db/change_tracker.dart';
import 'package:ai_calendar/db/daos/sync_dao.dart';
import 'package:ai_calendar/db/repository.dart';
import 'package:ai_calendar/models/models.dart';
import 'package:ai_calendar/services/month_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
// ignore: depend_on_referenced_packages
import 'package:sqlite3/open.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final dir = Directory.systemTemp.createTempSync('duastella_db_test');
  SharedPreferences.setMockInitialValues({});
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/path_provider'),
          (_) async => dir.path);
  AppDatabase.initFactory();
  // Some systems only ship the versioned library name.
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

  final repo = Repository.instance;
  final today = DateUtils.dateOnly(DateTime.now());
  // Calendar days: adding 24 h lands on the same date across a DST change.
  DateTime inDays(int d) => DateTime(today.year, today.month, today.day + d);
  var n = 0;

  Metric metric(String name, {double current = 0, DateTime? start}) => Metric(
        ObjectiveId: 0,
        name: name,
        unit: 'reps',
        actionDescription: name,
        target: 100,
        current: current,
        startDate: start ?? today,
        deadline: inDays(60),
        timePerAction: 10,
      );

  Future<Objective> goal(List<Metric> metrics) async {
    final o = await repo.objective.insertObjectiveWithIndicators(
      Objective(
        name: 'Goal ${n++}',
        unit: 'reps',
        goal: 100,
        deadline: inDays(60),
      ),
      metrics,
    );
    return (await repo.objective.getObjectives())
        .firstWhere((x) => x.id == o.id);
  }

  Future<Objective> reload(Objective o) async =>
      (await repo.objective.getObjectives()).firstWhere((x) => x.id == o.id);

  DayBlock block(int? metricId, {double reps = 3, int hour = 9}) => DayBlock(
        start: TimeOfDay(hour: hour, minute: 0),
        end: TimeOfDay(hour: hour, minute: 30),
        action: ActionType.exercise,
        description: 'block $hour',
        priority: 1,
        origin: metricId == null ? 'ai' : 'indicator',
        metricId: metricId,
        reps: metricId == null ? null : reps,
      );

  Future<DayPlan> plan(List<DayBlock> blocks, {DateTime? day}) =>
      repo.dayPlan.savePlan(DayPlan(
        targetDate: day ?? today,
        activationLevel: ActivationLevel.normal,
        blocks: blocks,
      ));

  test('editing a goal keeps indicator ids and start dates, so ticks count',
      () async {
    final started = inDays(-20);
    final o = await goal([metric('Shoulder', start: started)]);
    final m = o.metrics.single;
    final p = await plan([block(m.id)]);

    await repo.objective.updateObjectiveWithIndicators(
      o.copyWith(name: '${o.name} (renamed)'),
      [
        (
          metric: m.copyWith(name: 'Shoulder press'),
          setCurrent: false,
          setPractice: false,
        ),
      ],
    );
    final edited = (await reload(o)).metrics.single;
    expect(edited.id, m.id);
    expect(edited.name, 'Shoulder press');
    expect(DateUtils.dateOnly(edited.startDate), started);

    expect(await repo.dayPlan.setBlockDone(p.blocks.single.id!, true), isTrue);
    expect((await reload(o)).metrics.single.current, 3);
  });

  test('saving the form with "Current" untouched keeps reps logged meanwhile',
      () async {
    final o = await goal([metric('Squats')]);
    final m = o.metrics.single; // what the form loaded: current 0
    final p = await plan([block(m.id, hour: 10)]);
    await repo.dayPlan.setBlockDone(p.blocks.single.id!, true); // +3

    await repo.objective.updateObjectiveWithIndicators(o, [
      (metric: m, setCurrent: false, setPractice: false),
    ]);
    expect((await reload(o)).metrics.single.current, 3);

    // Changing it by hand sets it, and later ticks add on top.
    await repo.objective.updateObjectiveWithIndicators(o, [
      (metric: m.copyWith(current: 10), setCurrent: true, setPractice: false),
    ]);
    expect((await reload(o)).metrics.single.current, 10);
    await repo.dayPlan.setBlockDone(p.blocks.single.id!, false); // -3
    expect((await reload(o)).metrics.single.current, 7);
  });

  test('removing an indicator or a goal unlinks today\'s blocks', () async {
    final o = await goal([metric('Keep'), metric('Drop')]);
    final keep = o.metrics[0];
    final drop = o.metrics[1];
    final p = await plan([block(keep.id, hour: 8), block(drop.id, hour: 11)]);

    await repo.objective.updateObjectiveWithIndicators(o, [
      (metric: keep, setCurrent: false, setPractice: false),
    ]);
    var blocks = (await repo.dayPlan.getPlanForDate(today))!.blocks;
    expect(blocks.firstWhere((b) => b.description == 'block 8').metricId,
        keep.id);
    expect(blocks.firstWhere((b) => b.description == 'block 11').metricId,
        isNull);

    await repo.objective.deleteObjective(o.id!);
    blocks = (await repo.dayPlan.getPlanForDate(today))!.blocks;
    expect(blocks.every((b) => b.metricId == null), isTrue);
    expect(p.blocks, hasLength(2));
  });

  test('a tick counts once, however many times it is sent', () async {
    final o = await goal([metric('Pushups')]);
    final p = await plan([block(o.metrics.single.id, hour: 12)]);
    final id = p.blocks.single.id!;

    expect(await repo.dayPlan.setBlockDone(id, true), isTrue);
    // The widget and a notification pressing "Done" too.
    expect(await repo.dayPlan.setBlockDone(id, true), isFalse);
    final results = await Future.wait(
        [repo.dayPlan.setBlockDone(id, true), repo.dayPlan.setBlockDone(id, true)]);
    expect(results, [false, false]);
    expect((await reload(o)).metrics.single.current, 3);

    expect(await repo.dayPlan.setBlockDone(id, false), isTrue);
    expect(await repo.dayPlan.setBlockDone(id, false), isFalse);
    expect((await reload(o)).metrics.single.current, 0);
  });

  test('another day\'s plan never moves an indicator', () async {
    final o = await goal([metric('Tomorrow')]);
    final p = await plan([block(o.metrics.single.id)],
        day: inDays(1));
    expect(await repo.dayPlan.setBlockDone(p.blocks.single.id!, true), isTrue);
    expect((await reload(o)).metrics.single.current, 0);
  });

  test('re-saving a plan keeps its done blocks done, in one write', () async {
    final o = await goal([metric('Rows')]);
    final p = await plan([block(o.metrics.single.id, hour: 13), block(null)]);
    await repo.dayPlan.setBlockDone(p.blocks.first.id!, true);

    final replanned = await repo.dayPlan.savePlan(p.copyWith(blocks: [
      p.blocks.first.copyWith(isDone: true),
      p.blocks.last,
    ]));
    final loaded = (await repo.dayPlan.getPlanForDate(today))!;
    expect(loaded.blocks.where((b) => b.isDone), hasLength(1));
    // The new block id unticks the reps the old one ticked.
    final doneId = replanned.blocks.firstWhere((b) => b.isDone).id!;
    expect(await repo.dayPlan.setBlockDone(doneId, false), isTrue);
    expect((await reload(o)).metrics.single.current, 0);
  });

  test('a plan keeps its template, instructions and warnings', () async {
    final day = inDays(30);
    await repo.dayPlan.savePlan(DayPlan(
      targetDate: day,
      activationLevel: ActivationLevel.soft,
      warnings: const ['a || b', 'c'],
      templateId: 7,
      userPrompt: 'gym at 18:00',
    ));
    final loaded = (await repo.dayPlan.getPlanForDate(day))!;
    expect(loaded.warnings, ['a || b', 'c']);
    expect(loaded.templateId, 7);
    expect(loaded.userPrompt, 'gym at 18:00');
    // Warnings saved by older versions still read.
    expect(
        DayPlan.fromMap({
          'target_date': '2030-01-01',
          'activation_level': 'normal',
          'context_switches': 0,
          'warnings': 'x||y',
        }).warnings,
        ['x', 'y']);
  });

  test('setting "Current" by hand reads the row fresh', () async {
    final o = await goal([metric('Laps')]);
    final m = o.metrics.single;
    await repo.objective.addIndicatorProgress(m.id!, 4); // e.g. the widget
    await repo.objective.setIndicatorCurrent(m.id!, 20);
    final after = (await reload(o)).metrics.single;
    expect(after.current, 20);
    expect(after.name, 'Laps');
    await repo.objective.addIndicatorProgress(m.id!, 1);
    expect((await reload(o)).metrics.single.current, 21);
  });

  test('reps logged on two devices add up after a sync', () async {
    final o = await goal([metric('Synced')]);
    final m = o.metrics.single;
    await repo.objective.addIndicatorProgress(m.id!, 2); // this device
    final d = await AppDatabase.instance.db;
    final uid = (await d.query('metrics',
            columns: ['uid'], where: 'id = ?', whereArgs: [m.id]))
        .first['uid'] as String;
    final row = (await d.query('metrics', where: 'id = ?', whereArgs: [m.id]))
        .first;
    final later = DateTime.now().millisecondsSinceEpoch + 60000;

    await SyncDao(AppDatabase.instance).applyRemoteChanges([
      // The other device's copy of the metric, newer, with its own total
      // (3) that doesn't know about this device's 2.
      SyncChange(
        table: 'metrics',
        uid: uid,
        updatedAt: later,
        deviceId: 'other-device',
        deleted: false,
        data: {
          for (final e in row.entries)
            if (!{'id', 'uid', 'updated_at', 'device_id', 'deleted'}
                .contains(e.key))
              e.key: e.key == 'Objective_id'
                  ? (await d.query('Objectives',
                          columns: ['uid'],
                          where: 'id = ?',
                          whereArgs: [o.id]))
                      .first['uid']
                  : e.key == 'current'
                      ? 3.0
                      : e.value,
        },
      ),
      // ...and the 3 reps it logged.
      SyncChange(
        table: 'rep_log',
        uid: ChangeTracker.newUid(),
        updatedAt: later,
        deviceId: 'other-device',
        deleted: false,
        data: {'metric_id': uid, 'delta': 3.0, 'day': '2030-01-01'},
      ),
    ]);
    expect((await reload(o)).metrics.single.current, 5);
  });

  test('two devices planning the same day keep the done blocks', () async {
    final day = inDays(3);
    final p = await plan([block(null, hour: 7), block(null, hour: 8)],
        day: day);
    await repo.dayPlan.setBlockDone(p.blocks.first.id!, true);
    await SyncDao(AppDatabase.instance).applyRemoteChanges([
      SyncChange(
        table: 'day_plans',
        uid: ChangeTracker.newUid(),
        updatedAt: DateTime.now().millisecondsSinceEpoch + 60000,
        deviceId: 'other-device',
        deleted: false,
        data: {
          'target_date': day.toIso8601String().substring(0, 10),
          'activation_level': 'normal',
          'context_switches': 0,
        },
      ),
    ]);
    final blocks = (await repo.dayPlan.getPlanForDate(day))!.blocks;
    expect(blocks.map((b) => b.description), ['block 7']);
    expect(blocks.single.isDone, isTrue);
  });

  test('Month widget: a tick only when all the goal blocks are done',
      () async {
    final id = (await goal([metric('Month')])).metrics.single.id;
    String key(DateTime d) => d.toIso8601String().substring(0, 10);
    // Far back, so the other tests' plans aren't in the range.
    final all = await plan(
        [block(id), block(id, hour: 10), block(null, hour: 11)],
        day: inDays(-300));
    final some =
        await plan([block(id), block(id, hour: 10)], day: inDays(-299));
    await plan([block(null)], day: inDays(-298)); // no goal blocks
    // Past days: setBlockDone would tick them but add no reps.
    for (final b in [...all.blocks.where((b) => b.metricId != null),
      some.blocks.first]) {
      await repo.dayPlan.setBlockDone(b.id!, true);
    }

    final counts = await repo.dayPlan
        .getGoalBlockCountsBetween(inDays(-300), inDays(-298));
    expect(counts.keys.toSet(), {key(inDays(-300)), key(inDays(-299))});
    expect(counts[key(inDays(-300))], (total: 2, done: 2));
    expect(counts[key(inDays(-299))], (total: 2, done: 1));

    expect(MonthWidget.payload(counts, premium: true)['days'],
        {key(inDays(-300)): 'done', key(inDays(-299)): 'partial'});
    expect(MonthWidget.payload(counts, premium: false)['days'], isEmpty);
  });

  test('hours until 01:00: the block after midnight is last and counts',
      () async {
    final saved = await repo.userConfig.getConfig();
    await repo.userConfig.saveConfig(saved.copyWith(
      wakeTime: const TimeOfDay(hour: 9, minute: 0),
      bedTime: const TimeOfDay(hour: 1, minute: 30),
      usableStart: const TimeOfDay(hour: 9, minute: 0),
      usableEnd: const TimeOfDay(hour: 1, minute: 0),
    ));
    try {
      final o = await goal([metric('Night')]);
      final id = o.metrics.single.id;
      final day = inDays(-200);
      await plan([block(id, hour: 0), block(id, hour: 23)], day: day);

      final loaded = (await repo.dayPlan.getPlanForDate(day))!;
      expect(loaded.blocks.map((b) => b.start.hour), [23, 0]);

      // 00:40 the next morning: still that day, so its reps count.
      final at = DateTime(day.year, day.month, day.day + 1, 0, 40);
      expect(await repo.dayPlan.setBlockDone(loaded.blocks.last.id!, true,
          now: at), isTrue);
      expect((await reload(o)).metrics.single.current, 3);
    } finally {
      await repo.userConfig.saveConfig(saved);
    }
  });

  test('a catch-up answer can be changed, and reps never count twice', () async {
    final o = await goal([metric('Catch up')]);
    final day = inDays(-220);
    final id = (await plan([block(o.metrics.single.id, reps: 5)], day: day))
        .blocks
        .single
        .id!;
    Future<double> current() async => (await reload(o)).metrics.single.current;
    Future<DayBlock> saved() async =>
        (await repo.dayPlan.getPlanForDate(day))!.blocks.single;

    // Skipped by mistake, then done.
    expect(await repo.dayPlan.confirmPastBlock(id, BlockOutcome.skipped), isTrue);
    expect(await current(), 0);
    expect(await repo.dayPlan.changePastBlock(id, BlockOutcome.done), isTrue);
    expect(await current(), 5);
    expect((await saved()).isDone, isTrue);
    expect((await saved()).isSkipped, isFalse);

    // Pressing done again adds nothing.
    expect(await repo.dayPlan.changePastBlock(id, BlockOutcome.done), isTrue);
    expect(await current(), 5);

    // Done to part, then other reps: only the difference moves.
    await repo.dayPlan.changePastBlock(id, BlockOutcome.partial, reps: 2);
    expect(await current(), 2);
    expect((await saved()).isDone, isFalse);
    expect((await saved()).doneReps, 2);
    await repo.dayPlan.changePastBlock(id, BlockOutcome.partial, reps: 4);
    expect(await current(), 4);

    // Part to skipped takes its reps back.
    await repo.dayPlan.changePastBlock(id, BlockOutcome.skipped);
    expect(await current(), 0);
    expect((await saved()).isSkipped, isTrue);
    expect((await saved()).doneReps, isNull);

    // A first answer still can't overwrite one already given.
    expect(await repo.dayPlan.confirmPastBlock(id, BlockOutcome.done), isFalse);
    expect(await current(), 0);
  });

  test("a day that hasn't passed can't be changed through the catch-up",
      () async {
    final o = await goal([metric('Not past')]);
    final id = (await plan([block(o.metrics.single.id)], day: inDays(1)))
        .blocks
        .single
        .id!;
    expect(await repo.dayPlan.changePastBlock(id, BlockOutcome.done), isFalse);
    expect((await reload(o)).metrics.single.current, 0);
  });
}
