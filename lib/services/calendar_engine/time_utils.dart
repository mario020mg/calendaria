import 'package:ai_calendar/models/models.dart';

/// A Flutter-free clock value, so engine files can avoid importing
/// `package:flutter/material.dart` directly (the original `CalendarEngine`
/// imported it solely for `TimeOfDay`).
///
/// Caveat: `models.dart` itself still depends on Flutter — `UserConfig`,
/// `TemplateBlock`, and `DayBlock` all hold real `TimeOfDay` fields, and
/// `ActionType` holds a `Color`. So this removes the *direct* Flutter import
/// from the engine logic files, but doesn't make the engine runnable as
/// plain Dart end-to-end — the data still arrives Flutter-typed. Full
/// decoupling (e.g. for a CLI tool or server-side reuse) would also require
/// `models.dart` to express time-of-day and color as plain Dart types, with
/// conversion to `TimeOfDay`/`Color` happening only at the widget boundary.
/// Convert to/from `TimeOfDay` at that boundary, e.g.:
///
///   ClockTime.fromTimeOfDay(timeOfDayPicker.value)
///   clockTime.toTimeOfDay() // when handing a value back to a widget
class ClockTime {
  final int hour;
  final int minute;

  const ClockTime(this.hour, this.minute);

  /// Accepts anything with `.hour`/`.minute` — both `TimeOfDay` and
  /// `DateTime` satisfy this — without importing Flutter to name the type.
  factory ClockTime.fromTimeOfDay(dynamic t) => ClockTime(t.hour, t.minute);

  int get totalMinutes => hour * 60 + minute;

  String format() =>
      '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';

  @override
  String toString() => format();
}

class TimeUtils {
  /// Formats a TimeOfDay-like object (anything with .hour/.minute) as HH:mm.
  static String fmt(dynamic t) => ClockTime.fromTimeOfDay(t).format();

  /// Returns a date-only ISO string (YYYY-MM-DD), avoiding the repeated
  /// `.toIso8601String().substring(0, 10)` calls scattered through the
  /// original context builder.
  static String dateOnly(DateTime d) => d.toIso8601String().substring(0, 10);

  static int usableMinutes(UserConfig cfg) {
    final s = ClockTime.fromTimeOfDay(cfg.usableStart).totalMinutes;
    final e = ClockTime.fromTimeOfDay(cfg.usableEnd).totalMinutes;
    return e - s;
  }

  /// Returns the (min, max) range of minutes the user should be "active"
  /// today, given their usable-day length and the chosen activation level.
  static (int min, int max) targetActiveMinutes(
      UserConfig cfg, ActivationLevel level) {
    final total = usableMinutes(cfg);
    return ((total * level.min).round(), (total * level.max).round());
  }
}
