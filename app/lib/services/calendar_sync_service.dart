import 'dart:ui' show Color;

import 'package:device_calendar/device_calendar.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/timezone.dart' as tz;

import '../db/repository.dart';
import '../l10n/l10n.dart';
import '../models/models.dart';
import '../utils/platform_support.dart';
import 'calendar_engine/time_utils.dart';
import 'calendar_sync_settings.dart';

/// One calendar from an account on the device (Google, Apple/iCloud,
/// Outlook/Exchange...), as shown in the Settings picker.
class DeviceCalendarInfo {
  final String id;
  final String name;
  final String? accountName;
  final bool readOnly;
  final int? color;
  const DeviceCalendarInfo(
      {required this.id,
      required this.name,
      this.accountName,
      this.readOnly = false,
      this.color});
}

/// Talks to the device's calendars through the `device_calendar` plugin:
/// asks for calendar permission, lists the calendars and keeps which of them
/// the user picked to check for busy time. Every call is gated on
/// [CalendarSyncSettings.readEnabled] and makes no plugin call while it is
/// off. The picked IDs live in shared_preferences under [selectedKey].
class CalendarSyncService {
  static final CalendarSyncService instance = CalendarSyncService();

  static const selectedKey = 'calendar_sync_selected_ids';

  /// Name of the calendar the plan is written to; never offered for reading.
  static const duaStellaName = 'DuaStella';

  CalendarSyncService({DeviceCalendarPlugin? plugin, CalendarSyncSettings? settings})
      : _plugin = plugin ?? DeviceCalendarPlugin(),
        _settings = settings ?? CalendarSyncSettings.instance;

  final DeviceCalendarPlugin _plugin;
  final CalendarSyncSettings _settings;

  /// IDs of the calendars whose events the plan must avoid.
  final ValueNotifier<Set<String>> selectedIds = ValueNotifier(const {});

  /// `device_calendar` only works on Android/iOS; elsewhere every call
  /// below returns its "off" value without touching the plugin.
  static bool get supported => PlatformSupport.deviceCalendar;

  bool get _readOn => supported && _settings.readEnabled.value;

  /// Whether calendar access is already granted (false while read is off).
  Future<bool> hasPermission() async {
    if (!_readOn) return false;
    try {
      final r = await _plugin.hasPermissions();
      return r.isSuccess && (r.data ?? false);
    } catch (e) {
      debugPrint('CalendarSyncService.hasPermission failed: $e');
      return false;
    }
  }

  /// Asks the OS for calendar access when not granted yet.
  Future<bool> requestPermission() async {
    if (!_readOn) return false;
    if (await hasPermission()) return true;
    try {
      final r = await _plugin.requestPermissions();
      return r.isSuccess && (r.data ?? false);
    } catch (e) {
      debugPrint('CalendarSyncService.requestPermission failed: $e');
      return false;
    }
  }

  /// The device's calendars, without the 'DuaStella' one. Empty while read
  /// is off or access is not granted.
  Future<List<DeviceCalendarInfo>> listCalendars() async {
    if (!await hasPermission()) return const [];
    try {
      final r = await _plugin.retrieveCalendars();
      if (!r.isSuccess || r.data == null) return const [];
      return [
        for (final c in r.data!)
          if (c.id != null && c.name != duaStellaName)
            DeviceCalendarInfo(
                id: c.id!,
                name: c.name ?? c.id!,
                accountName: c.accountName,
                readOnly: c.isReadOnly ?? false,
                color: c.color),
      ];
    } catch (e) {
      debugPrint('CalendarSyncService.listCalendars failed: $e');
      return const [];
    }
  }

  /// The busy time on [date] from the picked calendars, sorted by start.
  /// All-day, free/transparent and cancelled events are skipped, and each
  /// event is clipped to [date] (local midnight to midnight). Empty, with no
  /// plugin call, while read is off, access is missing or nothing is picked.
  Future<List<ExternalBusyBlock>> busyBlocksFor(DateTime date) async {
    if (!_readOn) return const [];
    if (!_selectionLoaded) await loadSelection();
    final ids = selectedIds.value;
    if (ids.isEmpty || !await hasPermission()) return const [];

    final dayStart = DateTime(date.year, date.month, date.day);
    final dayEnd = DateTime(date.year, date.month, date.day + 1);
    final names = {for (final c in await listCalendars()) c.id: c.name};
    final out = <ExternalBusyBlock>[];
    for (final id in ids) {
      // Skips a picked calendar that was since removed from the device.
      if (!names.containsKey(id)) continue;
      try {
        final r = await _plugin.retrieveEvents(
            id, RetrieveEventsParams(startDate: dayStart, endDate: dayEnd));
        if (!r.isSuccess || r.data == null) continue;
        for (final e in r.data!) {
          if (e.allDay == true) continue;
          if (e.availability == Availability.Free) continue;
          if (e.status == EventStatus.Canceled) continue;
          if (e.start == null || e.end == null) continue;
          var s = DateTime.fromMillisecondsSinceEpoch(
              e.start!.millisecondsSinceEpoch);
          var t = DateTime.fromMillisecondsSinceEpoch(
              e.end!.millisecondsSinceEpoch);
          if (s.isBefore(dayStart)) s = dayStart;
          if (t.isAfter(dayEnd)) t = dayEnd;
          if (!t.isAfter(s)) continue;
          out.add(ExternalBusyBlock(
              start: s,
              end: t,
              title: e.title ?? '',
              calendarId: id,
              calendarName: names[id] ?? ''));
        }
      } catch (e) {
        debugPrint('CalendarSyncService.busyBlocksFor($id) failed: $e');
      }
    }
    out.sort((a, b) => a.start.compareTo(b.start));
    return out;
  }

  // ---- Write-back: the day's plan into the 'DuaStella' calendar ----

  bool get _writeOn => supported && _settings.writeEnabled.value;

  /// Asks the OS for calendar access so the plan can be written; false
  /// with no plugin call while write-back is off.
  Future<bool> requestWriteAccess() async {
    if (!_writeOn) return false;
    try {
      final has = await _plugin.hasPermissions();
      if (has.isSuccess && (has.data ?? false)) return true;
      final r = await _plugin.requestPermissions();
      return r.isSuccess && (r.data ?? false);
    } catch (e) {
      debugPrint('CalendarSyncService.requestWriteAccess failed: $e');
      return false;
    }
  }

  /// Saves of the same day run one after another, so two quick saves
  /// can't both see the old events and both add new ones.
  Future<void> _writeQueue = Future.value();

  /// Writes [plan] to the 'DuaStella' calendar (created if missing): one
  /// event per non-free block. That day's events from an earlier save are
  /// deleted first, so regenerating or editing replaces them. Only the
  /// 'DuaStella' calendar is ever changed. Called by `DayPlanDao.savePlan`;
  /// does nothing (no plugin call) while write-back is off or calendar
  /// access isn't granted, and never throws.
  Future<void> writePlan(DayPlan plan) {
    if (!supported) return Future.value();
    final next = _writeQueue.then((_) => _writePlan(plan));
    _writeQueue = next.catchError((Object e) {
      debugPrint('CalendarSyncService.writePlan failed: $e');
    });
    return _writeQueue;
  }

  Future<void> _writePlan(DayPlan plan) async {
    await _settings.load();
    if (!_writeOn) return;
    final access = await _plugin.hasPermissions();
    if (!access.isSuccess || !(access.data ?? false)) return;

    final calendarId = await _duaStellaCalendarId();
    if (calendarId == null) return;

    final date = plan.targetDate;
    final dayStart = DateTime(date.year, date.month, date.day);
    // The plan's own span: when the day runs past midnight, from the end of
    // the previous day's (which owns the early hours) to the end of its own.
    final overnight = Duration(minutes: TimeUtils.nextDayUntil + 1);
    final spanStart = dayStart.add(overnight);
    final spanEnd = DateTime(date.year, date.month, date.day + 1).add(overnight);
    final store = Repository.instance.calendarSyncEvents;

    // The events written by the last save of this day...
    for (final old in await store.eventsFor(dayStart)) {
      if (old.calendarId != calendarId) continue;
      await _plugin.deleteEvent(calendarId, old.eventId);
    }
    // ...plus any whose ID was lost (e.g. the app closed mid-write).
    final left = await _plugin.retrieveEvents(calendarId,
        RetrieveEventsParams(startDate: spanStart, endDate: spanEnd));
    for (final e in left.data ?? const <Event>[]) {
      final start = e.start;
      if (e.eventId == null || start == null) continue;
      final s = DateTime.fromMillisecondsSinceEpoch(start.millisecondsSinceEpoch);
      if (s.isBefore(spanStart) || !s.isBefore(spanEnd)) continue;
      await _plugin.deleteEvent(calendarId, e.eventId);
    }

    final l = deviceL10n();
    final written = <String>[];
    for (final b in plan.blocks) {
      if (b.isFree) continue;
      // On the next date when past midnight of a day that runs past it.
      final s = TimeUtils.momentOn(dayStart, b.start);
      var t = TimeUtils.momentOn(dayStart, b.end);
      // A block ending at 00:00 ends at the next midnight.
      if (!t.isAfter(s)) t = t.add(const Duration(days: 1));
      final r = await _plugin.createOrUpdateEvent(Event(
        calendarId,
        title: b.description.isEmpty ? l.notifDefaultTitle : b.description,
        start: tz.TZDateTime.from(s, tz.local),
        end: tz.TZDateTime.from(t, tz.local),
      ));
      final id = r?.data;
      if (r != null && r.isSuccess && id != null) written.add(id);
    }
    await store.replaceFor(dayStart, calendarId, written);
  }

  /// Deletes the 'DuaStella' calendar (with all the plan events in it) and
  /// forgets the stored event IDs. Offered by Settings when write-back is
  /// turned off, so it does nothing while write-back is still on. Runs after
  /// any pending [writePlan]. Only writable calendars named 'DuaStella' are
  /// deleted. True when nothing of DuaStella is left on the device.
  Future<bool> removeDuaStellaCalendar() {
    // Nothing of DuaStella can be on a device without calendar support.
    if (!supported) return Future.value(true);
    final next = _writeQueue.then((_) => _removeDuaStellaCalendar());
    _writeQueue = next.then((_) {}, onError: (Object e) {
      debugPrint('CalendarSyncService.removeDuaStellaCalendar failed: $e');
    });
    return next.catchError((Object _) => false);
  }

  Future<bool> _removeDuaStellaCalendar() async {
    if (_writeOn) return false;
    final store = Repository.instance.calendarSyncEvents;
    final access = await _plugin.hasPermissions();
    if (!access.isSuccess || !(access.data ?? false)) {
      // Without access nothing can be deleted; ask for it once.
      final asked = await _plugin.requestPermissions();
      if (!asked.isSuccess || !(asked.data ?? false)) return false;
    }
    final r = await _plugin.retrieveCalendars();
    var ok = r.isSuccess;
    for (final c in r.data ?? const <Calendar>[]) {
      if (c.name != duaStellaName || c.id == null || c.isReadOnly == true) {
        continue;
      }
      final deleted = await _plugin.deleteCalendar(c.id!);
      if (deleted.isSuccess && (deleted.data ?? false)) continue;
      // The calendar can't be removed: delete the plan events in it instead.
      ok = false;
      for (final e in await store.all()) {
        if (e.calendarId == c.id) await _plugin.deleteEvent(c.id, e.eventId);
      }
    }
    await store.clear();
    return ok;
  }

  /// The ID of the writable 'DuaStella' calendar, created when missing.
  Future<String?> _duaStellaCalendarId() async {
    final r = await _plugin.retrieveCalendars();
    for (final c in r.data ?? const <Calendar>[]) {
      if (c.name == duaStellaName && c.id != null && c.isReadOnly != true) {
        return c.id;
      }
    }
    final created = await _plugin.createCalendar(duaStellaName,
        calendarColor: const Color(0xFF5B4BB7),
        localAccountName: duaStellaName);
    return created.isSuccess ? created.data : null;
  }

  bool _selectionLoaded = false;

  /// Reads the saved calendar selection.
  Future<void> loadSelection() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      selectedIds.value = (prefs.getStringList(selectedKey) ?? const []).toSet();
      _selectionLoaded = true;
    } catch (e) {
      debugPrint('CalendarSyncService.loadSelection failed: $e');
    }
  }

  /// Picks or unpicks calendar [id] and saves the selection.
  Future<void> setSelected(String id, bool on) async {
    final next = {...selectedIds.value};
    on ? next.add(id) : next.remove(id);
    selectedIds.value = next;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(selectedKey, next.toList());
  }
}
