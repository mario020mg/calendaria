import 'package:device_calendar/device_calendar.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/models.dart';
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

  bool get _readOn => _settings.readEnabled.value;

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
