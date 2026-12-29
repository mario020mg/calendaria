import 'package:sqflite/sqflite.dart';

import '../../models/models.dart';
import '../../services/progress_widget.dart';
import '../../utils/rep_split.dart';
import '../app_database.dart';
import '../change_tracker.dart';

/// An indicator to save with [ObjectiveDao.updateObjectiveWithIndicators]:
/// [metric] keeps its `id` when it already exists. Its `current` is only
/// written when [setCurrent] (the user changed "Current", or the rep was
/// split), and its practice level only when [setPractice] (a split) --
/// otherwise reps logged since the form opened would be overwritten.
typedef IndicatorEdit = ({Metric metric, bool setCurrent, bool setPractice});

class ObjectiveDao {
  ObjectiveDao(this._appDb);
  final AppDatabase _appDb;

  // ── Logged reps ──────────────────────────────────────────────────────
  //
  // A metric's `current` is `current_base` plus every live `rep_log` row
  // of it: ticking a block adds a row (+reps), unticking another (-reps).
  // Rows sync one by one, so reps logged on two devices add up instead of
  // one device's total overwriting the other's. `current` is kept as a
  // cached copy (see [recomputeCurrent]); `current_base` changes only when
  // the user sets the value by hand. A null `current_base` (a row written
  // by an older version) means `current` already is the total.

  static const _logSum = '(SELECT COALESCE(SUM(delta), 0) FROM rep_log '
      'WHERE rep_log.metric_id = metrics.id AND rep_log.deleted = 0)';

  /// Sets [metricId]'s cached `current` from its base and logged reps,
  /// never below 0. Not a change of its own, so not stamped for sync.
  static Future<void> recomputeCurrent(DatabaseExecutor ex, int metricId) =>
      ex.rawUpdate(
        'UPDATE metrics SET current = '
        'MAX(0, COALESCE(current_base, current - $_logSum) + $_logSum) '
        'WHERE id = ?',
        [metricId],
      );

  static Future<double> _loggedSum(DatabaseExecutor ex, int metricId) async {
    final rows = await ex.rawQuery(
        'SELECT COALESCE(SUM(delta), 0) AS s FROM rep_log '
        'WHERE metric_id = ? AND deleted = 0',
        [metricId]);
    return (rows.first['s'] as num).toDouble();
  }

  /// A metric row to insert: its `current` is its base, with no reps
  /// logged yet.
  static Map<String, Object?> _newMetricRow(Metric m, int objectiveId) => {
        ...m.copyWith(ObjectiveId: objectiveId).toMap()..remove('id'),
        'current_base': m.current,
      };

  /// Logs [delta] reps of [metricId] on [day] and counts them in its
  /// practice level, inside [txn] with stamp [s]. False (and nothing
  /// written) when the metric is gone.
  static Future<bool> applyProgress(Transaction txn, SyncStamp s, int metricId,
      double delta, DateTime day) async {
    final rows = await txn.query('metrics',
        where: 'id = ? AND deleted = 0', whereArgs: [metricId], limit: 1);
    if (rows.isEmpty) return false;
    final m = Metric.fromMap(rows.first).practised(delta, day);
    await txn.insert(
        'rep_log',
        s.insert({
          'metric_id': metricId,
          'delta': delta,
          'day': day.toIso8601String().substring(0, 10),
        }));
    await txn.update(
      'metrics',
      s.update({
        'practice': m.practice,
        'last_practiced': m.lastPracticed?.toIso8601String().substring(0, 10),
      }),
      where: 'id = ?',
      whereArgs: [metricId],
    );
    await recomputeCurrent(txn, metricId);
    return true;
  }

  /// Unlinks today's and later plan blocks from [metricIds] (indicators
  /// that were removed): they stay in the plan as plain blocks, and
  /// ticking them no longer tries to add reps to an indicator that's gone.
  static Future<void> _unlinkBlocks(
      Transaction txn, SyncStamp s, List<int> metricIds) async {
    if (metricIds.isEmpty) return;
    final today = DateTime.now().toIso8601String().substring(0, 10);
    final marks = List.filled(metricIds.length, '?').join(', ');
    await txn.rawUpdate(
      'UPDATE day_blocks SET metric_id = NULL, reps = NULL, '
      'updated_at = ?, device_id = ? '
      'WHERE deleted = 0 AND metric_id IN ($marks) AND plan_id IN '
      '(SELECT id FROM day_plans WHERE target_date >= ?)',
      [s.updatedAt, s.deviceId, ...metricIds, today],
    );
  }

  // ── Objectives ───────────────────────────────────────────────────────

  Future<List<Objective>> getObjectives() async {
    final d = await _appDb.db;
    final rows = await d.query('Objectives', where: 'deleted = 0');
    final objectives = <Objective>[];
    for (final row in rows) {
      final m = Objective.fromMap(row);
      // Several values on one day keep the order they were logged in.
      final entries = await d.query('Objective_entries',
          where: 'Objective_id = ? AND deleted = 0',
          whereArgs: [m.id],
          orderBy: 'date ASC, updated_at ASC, id ASC');
      // Insertion order is the order the user listed them in, which is the
      // step order of a step-by-step objective.
      final metricRows = await d.query('metrics',
          where: 'Objective_id = ? AND deleted = 0',
          whereArgs: [m.id],
          orderBy: 'id ASC');
      objectives.add(m.copyWith(
        history: entries.map(ObjectiveEntry.fromMap).toList(),
        metrics: metricRows.map(Metric.fromMap).toList(),
      ));
    }
    return objectives;
  }

  Future<void> updateObjective(Objective m) async {
    final d = await _appDb.db;
    final t = await ChangeTracker.instance.ready(d);
    // Usamos m.toMap() para mantener la consistencia con el resto del código y tus modelos
    await d.update(
      'Objectives',
      t.next().update(m.toMap()),
      where: 'id = ?',
      whereArgs: [m.id],
    );
    ProgressWidget.instance.refresh();
  }

  Future<Objective> insertObjective(Objective m) async {
    final d = await _appDb.db;
    final t = await ChangeTracker.instance.ready(d);
    final id = await d.insert('Objectives', t.next().insert(m.toMap()));
    ProgressWidget.instance.refresh();
    return m.copyWith(id: id);
  }

  /// Tombstones the objective with its history entries and metrics (soft
  /// deletes don't trigger the ON DELETE CASCADE), and unlinks today's and
  /// later blocks from its metrics.
  Future<void> deleteObjective(int id) async {
    final d = await _appDb.db;
    final t = await ChangeTracker.instance.ready(d);
    await d.transaction((txn) async {
      final s = t.next();
      final metricIds = [
        for (final r in await txn.query('metrics',
            columns: ['id'],
            where: 'Objective_id = ? AND deleted = 0',
            whereArgs: [id]))
          r['id'] as int,
      ];
      await _unlinkBlocks(txn, s, metricIds);
      for (final child in ['Objective_entries', 'metrics']) {
        await txn.update(child, s.tombstone,
            where: 'Objective_id = ? AND deleted = 0', whereArgs: [id]);
      }
      await txn
          .update('Objectives', s.tombstone, where: 'id = ?', whereArgs: [id]);
    });
    ProgressWidget.instance.refresh();
  }

  // ── Objective entries ────────────────────────────────────────────────

  Future<ObjectiveEntry> addObjectiveEntry(ObjectiveEntry e) async {
    final d = await _appDb.db;
    final t = await ChangeTracker.instance.ready(d);
    final id = await d.insert('Objective_entries', t.next().insert(e.toMap()));
    // A goal without indicators shows its last logged value.
    ProgressWidget.instance.refresh();
    return e.copyWith(id: id);
  }

  // ── Indicators (metrics) ─────────────────────────────────────────────

  /// Adds [delta] reps (negative to undo) to a metric -- used when a day
  /// block for it is marked (un)done -- and counts them in the practice
  /// level as of [on] (today by default, see `Metric.practised`). Never
  /// takes `current` below 0. Does nothing if the metric no longer exists
  /// or is deleted. Prefer `DayPlanDao.setBlockDone`, which does this and
  /// the block's done flag in one transaction.
  Future<void> addIndicatorProgress(int metricId, double delta,
      {DateTime? on}) async {
    final d = await _appDb.db;
    final t = await ChangeTracker.instance.ready(d);
    await d.transaction((txn) async {
      await applyProgress(txn, t.next(), metricId, delta, on ?? DateTime.now());
    });
    // Logged reps move the Progress widget (no-op until started).
    ProgressWidget.instance.refresh();
  }

  /// Sets a metric's `current` to [value] by hand (the goal screen's
  /// "Current" field), reading the row fresh in the same transaction so
  /// nothing else about it is overwritten. The difference counts as
  /// practice today (see `Metric.practised`).
  Future<void> setIndicatorCurrent(int metricId, double value) async {
    final d = await _appDb.db;
    final t = await ChangeTracker.instance.ready(d);
    await d.transaction((txn) async {
      final rows = await txn.query('metrics',
          where: 'id = ? AND deleted = 0', whereArgs: [metricId], limit: 1);
      if (rows.isEmpty) return;
      final fresh = Metric.fromMap(rows.first);
      final m = fresh.practised(value - fresh.current, DateTime.now());
      await txn.update(
        'metrics',
        t.next().update({
          'current_base': value - await _loggedSum(txn, metricId),
          'current': value < 0 ? 0 : value,
          'practice': m.practice,
          'last_practiced': m.lastPracticed?.toIso8601String().substring(0, 10),
        }),
        where: 'id = ?',
        whereArgs: [metricId],
      );
    });
    ProgressWidget.instance.refresh();
  }

  /// Saves the milestones of several indicators (by metric id) in one
  /// transaction. Only `milestones` changes: progress, practice and plan
  /// links stay as they are.
  Future<void> setMilestones(Map<int, List<Milestone>> byMetric) async {
    if (byMetric.isEmpty) return;
    final d = await _appDb.db;
    final t = await ChangeTracker.instance.ready(d);
    await d.transaction((txn) async {
      final s = t.next();
      for (final e in byMetric.entries) {
        await txn.update(
            'metrics', s.update({'milestones': Milestone.encode(e.value)}),
            where: 'id = ? AND deleted = 0', whereArgs: [e.key]);
      }
    });
  }

  /// Saves the goal-tree joins of several indicators (by metric id; see
  /// `Metric.groups`) in one transaction. Only `groups` changes.
  Future<void> setGroups(Map<int, List<String>> byMetric) async {
    if (byMetric.isEmpty) return;
    final d = await _appDb.db;
    final t = await ChangeTracker.instance.ready(d);
    await d.transaction((txn) async {
      final s = t.next();
      for (final e in byMetric.entries) {
        await txn.update(
            'metrics', s.update({'groups': Metric.encodeGroups(e.value)}),
            where: 'id = ? AND deleted = 0', whereArgs: [e.key]);
      }
    });
  }

  /// Turns every saved rep over 2 hours into more, shorter reps with the
  /// same total work and progress (see `splitLongRep`), in one transaction.
  /// Metrics keep their ids, so plan blocks stay linked. Returns whether
  /// anything changed.
  Future<bool> splitLongReps() async {
    final d = await _appDb.db;
    final t = await ChangeTracker.instance.ready(d);
    return d.transaction((txn) async {
      final rows = await txn.query('metrics',
          where: 'timePerAction > ? AND deleted = 0',
          whereArgs: [maxRepMinutes]);
      if (rows.isEmpty) return false;
      final s = t.next();
      for (final row in rows) {
        final m = splitLongRep(Metric.fromMap(row));
        await txn.update(
            'metrics',
            s.update({
              ...m.toMap(),
              // The logged reps stay in the old size: the base takes up
              // the difference, so the total is the split one.
              'current_base': m.current - await _loggedSum(txn, m.id!),
            }),
            where: 'id = ?',
            whereArgs: [m.id]);
      }
      return true;
    });
  }

  // ── Consolidated writes (cycle #22) ────────────────────────────────────
  //
  // An objective and its metrics are always written together in one
  // `db.transaction(...)`, so an error or app kill midway can't leave an
  // objective with a partial metric set. Each metric is rebuilt with the
  // objective's real id rather than trusting the caller's
  // `Metric.ObjectiveId` -- the create case doesn't know the objective's id
  // until the insert happens inside the transaction.

  /// Inserts [objective] and all of [metrics] together in one transaction,
  /// optionally logging [initialValue] as the objective's first history
  /// entry. Returns the saved [Objective] with its assigned id.
  Future<Objective> insertObjectiveWithIndicators(
    Objective objective,
    List<Metric> metrics, {
    double? initialValue,
  }) async {
    final d = await _appDb.db;
    final t = await ChangeTracker.instance.ready(d);
    final id = await d.transaction((txn) async {
      final s = t.next();
      final id = await txn.insert('Objectives', s.insert(objective.toMap()));
      if (initialValue != null) {
        await txn.insert(
          'Objective_entries',
          s.insert(ObjectiveEntry(
            ObjectiveId: id,
            date: DateTime.now(),
            value: initialValue,
          ).toMap()),
        );
      }
      for (final m in metrics) {
        await txn.insert('metrics', s.insert(_newMetricRow(m, id)));
      }
      return id;
    });
    ProgressWidget.instance.refresh();
    return objective.copyWith(id: id);
  }

  /// Inserts every objective in [objectives] with its own `metrics`, all in
  /// one transaction -- the objective builder's "create them all": either
  /// every objective is saved or none is.
  Future<void> insertObjectives(List<Objective> objectives) async {
    final d = await _appDb.db;
    final t = await ChangeTracker.instance.ready(d);
    await d.transaction((txn) async {
      final s = t.next();
      for (final o in objectives) {
        final id = await txn.insert('Objectives', s.insert(o.toMap()));
        for (final m in o.metrics) {
          await txn.insert('metrics', s.insert(_newMetricRow(m, id)));
        }
      }
    });
    ProgressWidget.instance.refresh();
  }

  /// Updates [objective] and its metrics in one transaction. Metrics that
  /// already exist are updated in place, so they keep their ids (plan
  /// blocks stay linked to them), their start date and the reps logged
  /// since the form opened (see [IndicatorEdit]); new ones are inserted;
  /// ones no longer in [edits] are tombstoned and today's and later blocks
  /// are unlinked from them.
  Future<void> updateObjectiveWithIndicators(
    Objective objective,
    List<IndicatorEdit> edits,
  ) async {
    final d = await _appDb.db;
    final t = await ChangeTracker.instance.ready(d);
    final objectiveId = objective.id!;
    await d.transaction((txn) async {
      final s = t.next();
      await txn.update(
        'Objectives',
        s.update(objective.toMap()),
        where: 'id = ?',
        whereArgs: [objectiveId],
      );
      final live = <int, Metric>{
        for (final r in await txn.query('metrics',
            where: 'Objective_id = ? AND deleted = 0',
            whereArgs: [objectiveId]))
          r['id'] as int: Metric.fromMap(r),
      };
      final kept = <int>{};
      for (final e in edits) {
        final m = e.metric;
        final old = m.id == null ? null : live[m.id];
        if (old == null) {
          await txn.insert('metrics', s.insert(_newMetricRow(m, objectiveId)));
          continue;
        }
        kept.add(old.id!);
        final row = <String, Object?>{
          'name': m.name,
          'unit': m.unit,
          'action_description': m.actionDescription,
          'target': m.target,
          'deadline': m.deadline.toIso8601String().substring(0, 10),
          'timePerAction': m.timePerAction,
          'max_reps_per_day': m.maxRepsPerDay,
          'learning_rate': m.learningRate,
          'time_from': m.timeFrom,
          'time_to': m.timeTo,
          'is_priority': m.isPriority ? 1 : 0,
          'milestones': Milestone.encode(m.milestones),
          'groups': Metric.encodeGroups(m.groups),
          'needs': Metric.encodeGroups(m.needs),
        };
        if (e.setCurrent) {
          row['current_base'] = m.current - await _loggedSum(txn, old.id!);
          row['current'] = m.current < 0 ? 0 : m.current;
          if (!e.setPractice) {
            final p = old.practised(m.current - old.current, DateTime.now());
            row['practice'] = p.practice;
            row['last_practiced'] =
                p.lastPracticed?.toIso8601String().substring(0, 10);
          }
        }
        if (e.setPractice) {
          row['practice'] = m.practice;
          row['last_practiced'] =
              m.lastPracticed?.toIso8601String().substring(0, 10);
        }
        await txn.update('metrics', s.update(row),
            where: 'id = ?', whereArgs: [old.id]);
      }
      final removed = [
        for (final id in live.keys)
          if (!kept.contains(id)) id
      ];
      await _unlinkBlocks(txn, s, removed);
      for (final id in removed) {
        await txn
            .update('metrics', s.tombstone, where: 'id = ?', whereArgs: [id]);
      }
    });
    ProgressWidget.instance.refresh();
  }
}
