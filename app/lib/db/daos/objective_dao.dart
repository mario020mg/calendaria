import '../../models/models.dart';
import '../../services/progress_widget.dart';
import '../../utils/rep_split.dart';
import '../app_database.dart';
import '../change_tracker.dart';

class ObjectiveDao {
  ObjectiveDao(this._appDb);
  final AppDatabase _appDb;

  // ── Objectives ───────────────────────────────────────────────────────

  Future<List<Objective>> getObjectives() async {
    final d = await _appDb.db;
    final rows = await d.query('Objectives', where: 'deleted = 0');
    final objectives = <Objective>[];
    for (final row in rows) {
      final m = Objective.fromMap(row);
      final entries = await d.query('Objective_entries',
          where: 'Objective_id = ? AND deleted = 0',
          whereArgs: [m.id],
          orderBy: 'date ASC');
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
  /// deletes don't trigger the ON DELETE CASCADE).
  Future<void> deleteObjective(int id) async {
    final d = await _appDb.db;
    final t = await ChangeTracker.instance.ready(d);
    await d.transaction((txn) async {
      final s = t.next();
      for (final child in ['Objective_entries', 'metrics']) {
        await txn.update(child, s.tombstone,
            where: 'Objective_id = ? AND deleted = 0', whereArgs: [id]);
      }
      await txn.update('Objectives', s.tombstone,
          where: 'id = ?', whereArgs: [id]);
    });
    ProgressWidget.instance.refresh();
  }

  // ── Objective entries ────────────────────────────────────────────────

  Future<ObjectiveEntry> addObjectiveEntry(ObjectiveEntry e) async {
    final d = await _appDb.db;
    final t = await ChangeTracker.instance.ready(d);
    final id =
        await d.insert('Objective_entries', t.next().insert(e.toMap()));
    return e.copyWith(id: id);
  }

  // ── Indicators (metrics) ─────────────────────────────────────────────

  Future<Metric> insertIndicator(Metric ind) async {
    final d = await _appDb.db;
    final t = await ChangeTracker.instance.ready(d);
    final id = await d.insert('metrics', t.next().insert(ind.toMap()));
    return ind.copyWith(id: id);
  }

  Future<void> updateIndicator(Metric ind) async {
    final d = await _appDb.db;
    final t = await ChangeTracker.instance.ready(d);
    await d.update('metrics', t.next().update(ind.toMap()),
        where: 'id = ?', whereArgs: [ind.id]);
  }

  /// Adds [delta] (negative to undo) to a metric's `current`, never going
  /// below 0 -- used when a day block for that metric is marked (un)done --
  /// and counts it in the practice level as of [on] (today by default, see
  /// `Metric.practised`). Read and written in one transaction, so it can't
  /// race a stale in-memory copy of the metric. Does nothing if the metric
  /// no longer exists or is deleted.
  Future<void> addIndicatorProgress(int metricId, double delta,
      {DateTime? on}) async {
    final d = await _appDb.db;
    final s = (await ChangeTracker.instance.ready(d)).next();
    await d.transaction((txn) async {
      final rows = await txn.query('metrics',
          where: 'id = ? AND deleted = 0', whereArgs: [metricId], limit: 1);
      if (rows.isEmpty) return;
      final m =
          Metric.fromMap(rows.first).practised(delta, on ?? DateTime.now());
      await txn.rawUpdate(
        'UPDATE metrics SET current = MAX(0, current + ?), practice = ?, '
        'last_practiced = ?, updated_at = ?, device_id = ? WHERE id = ?',
        [
          delta,
          m.practice,
          m.lastPracticed?.toIso8601String().substring(0, 10),
          s.updatedAt,
          s.deviceId,
          metricId,
        ],
      );
    });
    // Logged reps move the Progress widget (no-op until started).
    ProgressWidget.instance.refresh();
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
        await txn.update('metrics', s.update(m.toMap()),
            where: 'id = ?', whereArgs: [m.id]);
      }
      return true;
    });
  }

  /// Tombstones every metric of the objective.
  Future<void> deleteIndicatorsForObjective(int objectiveId) async {
    final d = await _appDb.db;
    final t = await ChangeTracker.instance.ready(d);
    await d.update('metrics', t.next().tombstone,
        where: 'Objective_id = ? AND deleted = 0', whereArgs: [objectiveId]);
  }

  // ── Consolidated writes (cycle #22) ────────────────────────────────────
  //
  // objective_form_screen.dart's `_save()` used to write an objective and
  // its metrics as several separate, un-transactioned calls to the methods
  // above (insertObjective, then addObjectiveEntry, then one insertIndicator
  // per metric on create; updateObjective, then
  // deleteIndicatorsForObjective, then one insertIndicator per metric on
  // edit). An error or app kill mid-sequence could leave an objective with
  // a partial or empty metric set, silently breaking the pacing math every
  // other screen depends on -- the same class of bug cycle #19 already
  // fixed for WeekTemplateDao.insertTemplate/updateTemplate,
  // AnnualEventDao.insertEvent/updateEvent, and DayPlanDao.savePlan, but
  // missed here. The two methods below wrap the whole write in
  // `db.transaction(...)`, the same fix shape, and are what `_save()` now
  // calls instead. Each metric is rebuilt with the objective's real id
  // rather than trusting the caller's `Metric.ObjectiveId` -- the create
  // case doesn't know the objective's id until the insert happens inside
  // the transaction, mirroring how WeekTemplateDao.insertTemplate/
  // updateTemplate rebuild each TemplateBlock with the real `templateId`
  // instead of trusting the caller's.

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
        await txn.insert(
          'metrics',
          s.insert(Metric(
            ObjectiveId: id,
            name: m.name,
            unit: m.unit,
            actionDescription: m.actionDescription,
            target: m.target,
            current: m.current,
            startDate: m.startDate,
            deadline: m.deadline,
            timePerAction: m.timePerAction,
            maxRepsPerDay: m.maxRepsPerDay,
            learningRate: m.learningRate,
            practice: m.practice,
            lastPracticed: m.lastPracticed,
          ).toMap()),
        );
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
          await txn.insert(
              'metrics', s.insert(m.copyWith(ObjectiveId: id).toMap()));
        }
      }
    });
    ProgressWidget.instance.refresh();
  }

  /// Updates [objective] and atomically replaces its whole metric set with
  /// [metrics] (tombstone-then-reinsert) in one transaction, instead of the
  /// separate `updateObjective`/`deleteIndicatorsForObjective`/
  /// `insertIndicator`-loop calls this used to be.
  Future<void> updateObjectiveWithIndicators(
    Objective objective,
    List<Metric> metrics,
  ) async {
    final d = await _appDb.db;
    final t = await ChangeTracker.instance.ready(d);
    await d.transaction((txn) async {
      final s = t.next();
      await txn.update(
        'Objectives',
        s.update(objective.toMap()),
        where: 'id = ?',
        whereArgs: [objective.id],
      );
      await txn.update(
        'metrics',
        s.tombstone,
        where: 'Objective_id = ? AND deleted = 0',
        whereArgs: [objective.id],
      );
      for (final m in metrics) {
        await txn.insert(
          'metrics',
          s.insert(Metric(
            ObjectiveId: objective.id!,
            name: m.name,
            unit: m.unit,
            actionDescription: m.actionDescription,
            target: m.target,
            current: m.current,
            startDate: m.startDate,
            deadline: m.deadline,
            timePerAction: m.timePerAction,
            maxRepsPerDay: m.maxRepsPerDay,
            learningRate: m.learningRate,
            practice: m.practice,
            lastPracticed: m.lastPracticed,
          ).toMap()),
        );
      }
    });
    ProgressWidget.instance.refresh();
  }
}
