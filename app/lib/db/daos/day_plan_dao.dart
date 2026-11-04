import 'dart:math' as math;

import 'package:flutter/foundation.dart';

import '../../models/models.dart';
import '../../services/calendar_engine/time_utils.dart';
import '../../services/calendar_sync_service.dart';
import '../../services/month_widget.dart';
import '../../services/plan_notifications.dart';
import '../../services/progress_widget.dart';
import '../../services/today_widget.dart';
import '../app_database.dart';
import '../change_tracker.dart';
import 'objective_dao.dart';
import 'user_config_dao.dart';

class DayPlanDao {
  DayPlanDao(this._appDb);
  final AppDatabase _appDb;

  /// [date]'s plan, its blocks in the day's order: after midnight last when
  /// the usable hours run past it (`TimeUtils.planMinute`).
  Future<DayPlan?> getPlanForDate(DateTime date) async {
    // Fresh usable hours, for the order below and for every caller that
    // compares the plan's times.
    await _refreshHours();
    final d = await _appDb.db;
    final dateStr = date.toIso8601String().substring(0, 10);
    final rows = await d.query('day_plans',
        where: 'target_date = ? AND deleted = 0', whereArgs: [dateStr]);
    if (rows.isEmpty) return null;
    final plan = DayPlan.fromMap(rows.first);
    final blocks = await d.query('day_blocks',
        where: 'plan_id = ? AND deleted = 0',
        whereArgs: [plan.id],
        orderBy: 'start ASC');
    return plan.copyWith(blocks: sortedByDay(blocks.map(DayBlock.fromMap)));
  }

  /// Reads the usable hours so TimeUtils knows whether the day runs past
  /// midnight. Best effort: a plan still loads and saves without them.
  Future<void> _refreshHours() async {
    try {
      await UserConfigDao(_appDb).getConfig();
    } catch (e) {
      debugPrint('DayPlanDao: usable hours not read: $e');
    }
  }

  /// [blocks] by start in the plan's day (stable, so equal starts keep
  /// their order).
  static List<DayBlock> sortedByDay(Iterable<DayBlock> blocks) {
    final list = blocks.toList();
    final keyed = [for (var i = 0; i < list.length; i++) (i, list[i])]
      ..sort((a, b) {
        final c = TimeUtils.planMinute(a.$2.start)
            .compareTo(TimeUtils.planMinute(b.$2.start));
        return c != 0 ? c : a.$1.compareTo(b.$1);
      });
    return [for (final (_, b) in keyed) b];
  }

  // The blocks are replaced in one transaction, so an error or app kill
  // midway can't leave the day with only some of them. Every block is
  // rebuilt from the caller's fields (ignoring its own `id`/`planId`) and
  // keeps its `isDone`: a block already done (its reps already counted)
  // is saved done in the same transaction, so a replan never loses a tick
  // whose reps stay counted. The returned DayPlan carries each block's
  // real id.
  Future<DayPlan> savePlan(DayPlan plan) async {
    // Fresh usable hours: reminders and calendar events after midnight go
    // on the next date.
    await _refreshHours();
    final d = await _appDb.db;
    final tracker = await ChangeTracker.instance.ready(d);
    final dateStr = plan.targetDate.toIso8601String().substring(0, 10);
    final (id, savedBlocks) = await d.transaction((txn) async {
      final s = tracker.next();
      // A tombstoned plan for the day is revived (target_date is UNIQUE).
      final existing = await txn
          .query('day_plans', where: 'target_date = ?', whereArgs: [dateStr]);
      int id;
      if (existing.isNotEmpty) {
        id = existing.first['id'] as int;
        await txn.update('day_blocks', s.tombstone,
            where: 'plan_id = ? AND deleted = 0', whereArgs: [id]);
        // Without `id`: the caller's may be stale or null.
        final row = plan.toMap()..remove('id');
        await txn.update('day_plans', s.update({...row, 'deleted': 0}),
            where: 'id = ?', whereArgs: [id]);
      } else {
        id =
            await txn.insert('day_plans', s.insert(plan.toMap()..remove('id')));
      }
      final inserted = <DayBlock>[];
      for (final b in plan.blocks) {
        final block = DayBlock(
          planId: id,
          start: b.start,
          end: b.end,
          action: b.action,
          description: b.description,
          priority: b.priority,
          origin: b.origin,
          isFree: b.isFree,
          isDone: b.isDone,
          metricId: b.metricId,
          reps: b.reps,
          doneReps: b.doneReps,
          isSkipped: b.isSkipped,
        );
        final blockId = await txn.insert('day_blocks', s.insert(block.toMap()));
        inserted.add(DayBlock(
          id: blockId,
          planId: block.planId,
          start: block.start,
          end: block.end,
          action: block.action,
          description: block.description,
          priority: block.priority,
          origin: block.origin,
          isFree: block.isFree,
          isDone: block.isDone,
          metricId: block.metricId,
          reps: block.reps,
          doneReps: block.doneReps,
          isSkipped: block.isSkipped,
        ));
      }
      return (id, inserted);
    });
    final saved = DayPlan(
      id: id,
      targetDate: plan.targetDate,
      activationLevel: plan.activationLevel,
      contextSwitches: plan.contextSwitches,
      aiReasoning: plan.aiReasoning,
      warnings: plan.warnings,
      breakdown: plan.breakdown,
      blocks: savedBlocks,
      templateId: plan.templateId,
      userPrompt: plan.userPrompt,
    );
    // A reminder when each block starts (no-op until the plugin is set up).
    PlanNotifications.instance.schedulePlan(saved);
    // Replaces the day's events in the 'DuaStella' calendar (no-op while
    // write-back is off).
    CalendarSyncService.instance.writePlan(saved);
    // The Today home-screen widget shows today's plan (no-op until started).
    TodayWidget.instance.refresh();
    // The Progress widget shows the reps due today (no-op until started).
    ProgressWidget.instance.refresh();
    // The Month widget ticks the days whose goal blocks are all done.
    MonthWidget.instance.refresh();
    return saved;
  }

  /// Marks block [blockId] (un)done and, when its plan is today's and it
  /// works on an indicator, adds (removes) its reps to that indicator --
  /// both in one transaction. Only a real change counts: a block already
  /// in that state is left alone and false is returned, so the same tick
  /// can't add its reps twice (say, from the widget and a notification at
  /// once, or the app showing a stale state). [now] is for tests.
  Future<bool> setBlockDone(int blockId, bool done, {DateTime? now}) async {
    // Fresh usable hours: until a day that runs past midnight ends, its
    // plan is still today's.
    await _refreshHours();
    final d = await _appDb.db;
    final t = await ChangeTracker.instance.ready(d);
    final today = TimeUtils.planDay(now ?? DateTime.now());
    final changed = await d.transaction((txn) async {
      final rows = await txn.rawQuery(
        'SELECT b.is_done, b.metric_id, b.reps, p.target_date '
        'FROM day_blocks b JOIN day_plans p ON p.id = b.plan_id '
        'WHERE b.id = ? AND b.deleted = 0',
        [blockId],
      );
      if (rows.isEmpty || (rows.first['is_done'] == 1) == done) return false;
      final s = t.next();
      await txn.update('day_blocks', s.update({'is_done': done ? 1 : 0}),
          where: 'id = ?', whereArgs: [blockId]);
      final metricId = rows.first['metric_id'] as int?;
      final reps = (rows.first['reps'] as num?)?.toDouble();
      // Only today's work counts; a future plan's blocks can't be done yet.
      final isToday =
          rows.first['target_date'] == today.toIso8601String().substring(0, 10);
      if (metricId != null && reps != null && isToday) {
        await ObjectiveDao.applyProgress(
            txn, s, metricId, done ? reps : -reps, today);
      }
      return true;
    });
    if (!changed) return false;
    if (done) PlanNotifications.instance.cancelBlock(blockId);
    TodayWidget.instance.refresh();
    ProgressWidget.instance.refresh();
    MonthWidget.instance.refresh();
    return true;
  }

  /// Answers past block [blockId] in the morning catch-up and, for done or
  /// partial on an indicator block, adds the reps (all of them, or
  /// [reps] clamped between 0 and the planned reps) to that indicator as
  /// practice on the block's own date (`Metric.practised`) -- both in one
  /// transaction. Skipped adds nothing. Only a still unconfirmed block
  /// (`DayBlock.isUnconfirmed`) of a plan day before today's
  /// (`TimeUtils.planDay`) is answered, so the same block can't count
  /// twice and today's blocks stay with [setBlockDone]; otherwise false is
  /// returned. [now] is for tests.
  Future<bool> confirmPastBlock(int blockId, BlockOutcome outcome,
          {double? reps, DateTime? now}) =>
      _answerPastBlock(blockId, outcome,
          reps: reps, now: now, onlyUnconfirmed: true);

  /// Changes the answer of past block [blockId] (the user pressed the wrong
  /// one in the catch-up): the block takes the new [outcome] and its indicator
  /// the difference in reps, on the block's own date, so nothing counts twice.
  /// False for a plan day that isn't before today's. [now] is for tests.
  Future<bool> changePastBlock(int blockId, BlockOutcome outcome,
          {double? reps, DateTime? now}) =>
      _answerPastBlock(blockId, outcome,
          reps: reps, now: now, onlyUnconfirmed: false);

  Future<bool> _answerPastBlock(int blockId, BlockOutcome outcome,
      {double? reps, DateTime? now, required bool onlyUnconfirmed}) async {
    // Fresh usable hours: planDay depends on them.
    await _refreshHours();
    final d = await _appDb.db;
    final t = await ChangeTracker.instance.ready(d);
    final todayStr = TimeUtils.planDay(now ?? DateTime.now())
        .toIso8601String()
        .substring(0, 10);
    final changed = await d.transaction((txn) async {
      final rows = await txn.rawQuery(
        'SELECT b.metric_id, b.reps, b.is_done, b.is_skipped, b.done_reps, '
        'p.target_date '
        'FROM day_blocks b JOIN day_plans p ON p.id = b.plan_id '
        'WHERE b.id = ? AND b.deleted = 0 AND p.deleted = 0',
        [blockId],
      );
      if (rows.isEmpty) return false;
      final isDone = rows.first['is_done'] == 1;
      final isSkipped = rows.first['is_skipped'] == 1;
      final doneReps = (rows.first['done_reps'] as num?)?.toDouble();
      if (onlyUnconfirmed && (isDone || isSkipped || doneReps != null)) {
        return false;
      }
      final dayStr = (rows.first['target_date'] as String).substring(0, 10);
      if (dayStr.compareTo(todayStr) >= 0) return false;
      final metricId = rows.first['metric_id'] as int?;
      final planned = (rows.first['reps'] as num?)?.toDouble();
      // What its current answer already added to the indicator.
      final before = planned == null || isSkipped
          ? 0.0
          : isDone
              ? planned
              : doneReps ?? 0.0;
      final double counted;
      final Map<String, Object?> row;
      switch (outcome) {
        case BlockOutcome.done:
          counted = planned ?? 0;
          row = {'is_done': 1, 'is_skipped': 0, 'done_reps': null};
        case BlockOutcome.partial:
          final entered = math.max(0.0, reps ?? 0);
          counted = planned == null ? 0 : math.min(entered, planned);
          row = {
            'is_done': 0,
            'is_skipped': 0,
            'done_reps': planned == null ? entered : counted,
          };
        case BlockOutcome.skipped:
          counted = 0;
          row = {'is_done': 0, 'is_skipped': 1, 'done_reps': null};
      }
      final s = t.next();
      await txn.update('day_blocks', s.update(row),
          where: 'id = ?', whereArgs: [blockId]);
      if (metricId != null && counted != before) {
        await ObjectiveDao.applyProgress(
            txn, s, metricId, counted - before, DateTime.parse(dayStr));
      }
      return true;
    });
    if (!changed) return false;
    TodayWidget.instance.refresh();
    ProgressWidget.instance.refresh();
    MonthWidget.instance.refresh();
    return true;
  }

  /// The blocks of the [days] plan days before today's
  /// (`TimeUtils.planDay`) still unconfirmed (`DayBlock.isUnconfirmed`:
  /// not done, not skipped, no partial reps), keyed by plan date, oldest
  /// first, each day's blocks in the day's order. Today and future days are
  /// left out; days with nothing to confirm are absent. For the morning
  /// catch-up. [now] is for tests.
  Future<Map<DateTime, List<DayBlock>>> getUnconfirmedPastBlocks(
      {int days = 3, DateTime? now}) async {
    // Fresh usable hours: planDay and the day's order depend on them.
    await _refreshHours();
    final d = await _appDb.db;
    final today = TimeUtils.planDay(now ?? DateTime.now());
    final from = DateTime(today.year, today.month, today.day - days);
    final rows = await d.rawQuery(
      'SELECT b.*, p.target_date AS plan_date '
      'FROM day_blocks b JOIN day_plans p ON p.id = b.plan_id '
      'WHERE p.deleted = 0 AND b.deleted = 0 '
      'AND b.is_done = 0 AND b.is_skipped = 0 AND b.done_reps IS NULL '
      'AND p.target_date >= ? AND p.target_date < ? '
      'ORDER BY p.target_date ASC, b.start ASC',
      [
        from.toIso8601String().substring(0, 10),
        today.toIso8601String().substring(0, 10),
      ],
    );
    final byDay = <String, List<DayBlock>>{};
    for (final row in rows) {
      final day = (row['plan_date'] as String).substring(0, 10);
      byDay.putIfAbsent(day, () => []).add(DayBlock.fromMap(row));
    }
    final keys = byDay.keys.toList()..sort();
    return {
      for (final k in keys) DateTime.parse(k): sortedByDay(byDay[k]!),
    };
  }

  /// The days between [from] and [to] (both inclusive, date only) that
  /// already have a saved plan. Used by the upcoming-months view, which
  /// only needs to mark those days, so no blocks are read.
  Future<Set<DateTime>> getPlanDatesBetween(DateTime from, DateTime to) async {
    final d = await _appDb.db;
    final fromStr = from.toIso8601String().substring(0, 10);
    final toStr = to.toIso8601String().substring(0, 10);
    final rows = await d.query(
      'day_plans',
      columns: ['target_date'],
      where: 'target_date >= ? AND target_date <= ? AND deleted = 0',
      whereArgs: [fromStr, toStr],
    );
    return {
      for (final row in rows)
        DateTime.parse((row['target_date'] as String).substring(0, 10)),
    };
  }

  /// For each day between [from] and [to] (both inclusive, date only) whose
  /// plan works on a goal: its goal blocks (those with an indicator) and
  /// how many of them are done, keyed by `yyyy-MM-dd`. A block counts as
  /// done when ticked or answered done in the catch-up (`is_done`), or
  /// answered partial with all its planned reps (`done_reps >= reps`). A
  /// skipped block, a partial one short of its reps and an unconfirmed one
  /// don't, so their day stays `partial` in the widget. Used by the Month
  /// widget, so no blocks are read.
  Future<Map<String, ({int total, int done})>> getGoalBlockCountsBetween(
      DateTime from, DateTime to) async {
    final d = await _appDb.db;
    final rows = await d.rawQuery(
      'SELECT p.target_date AS day, COUNT(b.id) AS total, '
      'SUM(CASE WHEN b.is_done = 1 OR (b.done_reps IS NOT NULL '
      'AND b.reps IS NOT NULL AND b.done_reps >= b.reps) '
      'THEN 1 ELSE 0 END) AS done '
      'FROM day_plans p JOIN day_blocks b ON b.plan_id = p.id '
      'WHERE p.deleted = 0 AND b.deleted = 0 AND b.metric_id IS NOT NULL '
      'AND p.target_date >= ? AND p.target_date <= ? '
      'GROUP BY p.target_date',
      [
        from.toIso8601String().substring(0, 10),
        to.toIso8601String().substring(0, 10),
      ],
    );
    return {
      for (final row in rows)
        (row['day'] as String).substring(0, 10): (
          total: (row['total'] as num?)?.toInt() ?? 0,
          done: (row['done'] as num?)?.toInt() ?? 0,
        ),
    };
  }

  /// The plan "same day every day" repeats for [date]: the latest one before
  /// it with indicator blocks, made with the same week template ([templateId],
  /// null = none) if there is one, so a work day follows a work day; otherwise
  /// the latest of any template.
  Future<DayPlan?> getSameDayReference(DateTime date, int? templateId) async {
    final d = await _appDb.db;
    Future<String?> latest(String extra, List<Object?> args) async {
      final rows = await d.rawQuery('''
        SELECT p.target_date AS day FROM day_plans p
        WHERE p.target_date < ? AND p.deleted = 0 $extra AND EXISTS (
          SELECT 1 FROM day_blocks b WHERE b.plan_id = p.id AND b.deleted = 0
            AND b.metric_id IS NOT NULL)
        ORDER BY p.target_date DESC LIMIT 1
      ''', [date.toIso8601String().substring(0, 10), ...args]);
      return rows.isEmpty ? null : rows.first['day'] as String;
    }

    final day = await (templateId == null
            ? latest('AND p.template_id IS NULL', const [])
            : latest('AND p.template_id = ?', [templateId])) ??
        await latest('', const []);
    return day == null ? null : getPlanForDate(DateTime.parse(day));
  }

  Future<List<DayPlan>> getRecentPlans({int limit = 7}) async {
    final d = await _appDb.db;
    final today = DateTime.now().toIso8601String().substring(0, 10);
    final rows = await d.query(
      'day_plans',
      where: 'target_date < ? AND deleted = 0',
      whereArgs: [today],
      orderBy: 'target_date DESC',
      limit: limit,
    );
    final plans = <DayPlan>[];
    for (final row in rows) {
      final plan = DayPlan.fromMap(row);
      final blocks = await d.query(
        'day_blocks',
        where: 'plan_id = ? AND deleted = 0',
        whereArgs: [plan.id],
        orderBy: 'start ASC',
      );
      plans.add(plan.copyWith(blocks: blocks.map(DayBlock.fromMap).toList()));
    }
    return plans;
  }
}
