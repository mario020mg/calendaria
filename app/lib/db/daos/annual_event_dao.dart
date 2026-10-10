import '../../models/models.dart';
import '../app_database.dart';

class AnnualEventDao {
  AnnualEventDao(this._appDb);
  final AppDatabase _appDb;

  Future<List<AnnualEvent>> getEvents() async {
    final d = await _appDb.db;
    final rows = await d.query('annual_events');
    final events = <AnnualEvent>[];
    for (final row in rows) {
      final e = AnnualEvent.fromMap(row);
      final actions = await d.query('post_event_actions',
          where: 'event_id = ?', whereArgs: [e.id]);
      events.add(AnnualEvent(
        id: e.id,
        name: e.name,
        month: e.month,
        day: e.day,
        prepDays: e.prepDays,
        notes: e.notes,
        minActivation: e.minActivation,
        durationMinutes: e.durationMinutes,
        slot: e.slot,
        year: e.year,
        postActions: actions.map(PostEventAction.fromMap).toList(),
      ));
    }
    return events;
  }

  // FIX (cycle #19): see the matching note on updateEvent below --
  // insert-then-loop-insert is wrapped in a transaction for the same
  // atomicity reason (a mid-loop failure would otherwise leave the new
  // event row with only some of its post-actions written).
  Future<AnnualEvent> insertEvent(AnnualEvent e) async {
    final d = await _appDb.db;
    final id = await d.transaction((txn) async {
      final id = await txn.insert('annual_events', e.toMap());
      for (final p in e.postActions) {
        await txn.insert(
            'post_event_actions',
            PostEventAction(
                    eventId: id,
                    description: p.description,
                    deadlineHours: p.deadlineHours,
                    actionType: p.actionType)
                .toMap());
      }
      return id;
    });
    return AnnualEvent(
        id: id,
        name: e.name,
        month: e.month,
        day: e.day,
        prepDays: e.prepDays,
        notes: e.notes,
        minActivation: e.minActivation,
        durationMinutes: e.durationMinutes,
        slot: e.slot,
        year: e.year,
        postActions: e.postActions);
  }

  // FIX (cycle #19): the delete-then-reinsert sequence below used to run as
  // separate, un-transactioned statements against `d` -- an error or app
  // kill mid-loop could leave the DB with the old post_event_actions
  // deleted and only some of the new ones written. Wrapping it in
  // `db.transaction` makes the whole replace-post-actions operation atomic.
  Future<void> updateEvent(AnnualEvent e) async {
    final d = await _appDb.db;
    await d.transaction((txn) async {
      await txn.update('annual_events', e.toMap(),
          where: 'id = ?', whereArgs: [e.id]);
      await txn.delete('post_event_actions',
          where: 'event_id = ?', whereArgs: [e.id]);
      for (final p in e.postActions) {
        await txn.insert(
            'post_event_actions',
            PostEventAction(
                    eventId: e.id!,
                    description: p.description,
                    deadlineHours: p.deadlineHours,
                    actionType: p.actionType)
                .toMap());
      }
    });
  }

  Future<void> deleteEvent(int id) async {
    final d = await _appDb.db;
    await d.delete('annual_events', where: 'id = ?', whereArgs: [id]);
  }
}
