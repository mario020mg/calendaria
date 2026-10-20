import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The user's calendar-sync choices, both off until switched on in Settings:
/// [readEnabled] reads the device's Google/Apple/Outlook calendars so plans
/// avoid real meetings; [writeEnabled] writes the day's plan blocks to a
/// dedicated 'DuaStella' calendar. Kept in shared_preferences, so they
/// survive an app restart.
class CalendarSyncSettings {
  static final CalendarSyncSettings instance = CalendarSyncSettings();

  static const readKey = 'calendar_sync_read_enabled';
  static const writeKey = 'calendar_sync_write_enabled';

  final ValueNotifier<bool> readEnabled = ValueNotifier(false);
  final ValueNotifier<bool> writeEnabled = ValueNotifier(false);

  /// Reads the saved choices (off when never saved).
  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      readEnabled.value = prefs.getBool(readKey) ?? false;
      writeEnabled.value = prefs.getBool(writeKey) ?? false;
    } catch (e) {
      debugPrint('CalendarSyncSettings.load failed: $e');
    }
  }

  Future<void> setReadEnabled(bool on) async {
    readEnabled.value = on;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(readKey, on);
  }

  Future<void> setWriteEnabled(bool on) async {
    writeEnabled.value = on;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(writeKey, on);
  }
}
