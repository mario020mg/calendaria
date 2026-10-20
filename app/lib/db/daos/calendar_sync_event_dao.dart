import '../app_database.dart';

/// One event written to the device's 'DuaStella' calendar for a plan day.
class SyncedCalendarEvent {
  final String calendarId;
  final String eventId;
  const SyncedCalendarEvent(this.calendarId, this.eventId);
}

/// The device-calendar event IDs written for each plan day
/// (`calendar_sync_events`), so the next save of that day can delete them
/// instead of adding duplicates. Keyed by date, not by plan or block id,
/// since saving a plan re-inserts its blocks under new ids.
class CalendarSyncEventDao {
  CalendarSyncEventDao(this._appDb);
  final AppDatabase _appDb;

  static String _day(DateTime date) =>
      date.toIso8601String().substring(0, 10);

  /// The events written for [date].
  Future<List<SyncedCalendarEvent>> eventsFor(DateTime date) async {
    final d = await _appDb.db;
    final rows = await d.query('calendar_sync_events',
        where: 'target_date = ?', whereArgs: [_day(date)]);
    return [
      for (final r in rows)
        SyncedCalendarEvent(r['calendar_id'] as String, r['event_id'] as String),
    ];
  }

  /// Every stored event, for all days.
  Future<List<SyncedCalendarEvent>> all() async {
    final d = await _appDb.db;
    final rows = await d.query('calendar_sync_events');
    return [
      for (final r in rows)
        SyncedCalendarEvent(r['calendar_id'] as String, r['event_id'] as String),
    ];
  }

  /// Forgets every stored event, once the 'DuaStella' calendar is deleted.
  Future<void> clear() async {
    final d = await _appDb.db;
    await d.delete('calendar_sync_events');
  }

  /// Replaces [date]'s stored events with [eventIds] in [calendarId].
  Future<void> replaceFor(
      DateTime date, String calendarId, List<String> eventIds) async {
    final d = await _appDb.db;
    final day = _day(date);
    await d.transaction((txn) async {
      await txn.delete('calendar_sync_events',
          where: 'target_date = ?', whereArgs: [day]);
      for (final id in eventIds) {
        await txn.insert('calendar_sync_events', {
          'target_date': day,
          'calendar_id': calendarId,
          'event_id': id,
        });
      }
    });
  }
}
