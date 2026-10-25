import '../../models/models.dart';
import '../../services/calendar_sync_service.dart';
import '../../services/plan_notifications.dart';
import '../../services/progress_widget.dart';
import '../../services/today_widget.dart';
import '../app_database.dart';
import '../change_tracker.dart';

class DayPlanDao {
  DayPlanDao(this._appDb);
  final AppDatabase _appDb;

  Future<DayPlan?> getPlanForDate(DateTime date) async {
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
    return DayPlan(
      id: plan.id,
      targetDate: plan.targetDate,
      activationLevel: plan.activationLevel,
      contextSwitches: plan.contextSwitches,
      aiReasoning: plan.aiReasoning,
      warnings: plan.warnings,
      breakdown: plan.breakdown,
      blocks: blocks.map(DayBlock.fromMap).toList(),
    );
  }

  // FIX (cycle #19): the delete-then-reinsert sequence below used to run as
  // separate, un-transactioned statements against `d` -- an error or app
  // kill mid-loop could leave the DB with the old day_blocks deleted and
  // only some of the new ones written. Wrapping it in `db.transaction`
  // makes the whole replace-blocks operation atomic.
  //
  // FIX (cycle #25): every (re)inserted DayBlock is rebuilt from the
  // caller's fields (ignoring the caller's own `id`/`planId`, and now also
  // `isDone` -- a freshly-(re)saved block is always not done; the only way
  // to mark one done is the new setBlockDone below). The returned DayPlan
  // now carries each block's real DB-assigned id (captured from
  // txn.insert's return value) instead of echoing back the caller's input
  // blocks verbatim -- today_screen.dart needs a real id to call
  // setBlockDone on a block immediately after generating/adjusting a plan,
  // not only after the next reload via getPlanForDate.
  Future<DayPlan> savePlan(DayPlan plan) async {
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
        id = await txn.insert(
            'day_plans', s.insert(plan.toMap()..remove('id')));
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
          metricId: b.metricId,
          reps: b.reps,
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
          metricId: block.metricId,
          reps: block.reps,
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
    return saved;
  }

  /// The only write path for a block's done state -- see the cycle #25 note
  /// on savePlan above. A single-row UPDATE needs no transaction the way
  /// the delete-then-reinsert sequences above do.
  Future<void> setBlockDone(int blockId, bool done) async {
    final d = await _appDb.db;
    final s = (await ChangeTracker.instance.ready(d)).next();
    await d.update(
      'day_blocks',
      s.update({'is_done': done ? 1 : 0}),
      where: 'id = ? AND deleted = 0',
      whereArgs: [blockId],
    );
    if (done) PlanNotifications.instance.cancelBlock(blockId);
    TodayWidget.instance.refresh();
    ProgressWidget.instance.refresh();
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
      plans.add(DayPlan(
        id: plan.id,
        targetDate: plan.targetDate,
        activationLevel: plan.activationLevel,
        contextSwitches: plan.contextSwitches,
        aiReasoning: plan.aiReasoning,
        warnings: plan.warnings,
        breakdown: plan.breakdown,
        blocks: blocks.map(DayBlock.fromMap).toList(),
      ));
    }
    return plans;
  }
}
