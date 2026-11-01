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

  /// HH:mm on the clock: a time past midnight of the plan's day (hour 24
  /// and up, see [TimeUtils.planMinute]) shows as the next day's (01:00).
  String format() =>
      '${(hour % 24).toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';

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

  /// FIX (cycle #26): used to return the raw `end - start` difference with
  /// no guard, so an overnight-style window (end earlier than start) or an
  /// equal-time config silently produced a negative (or zero) value that
  /// flowed straight into the AI context (`usable_total_minutes`),
  /// `targetActiveMinutes`'s min/max bounds, and `ActivationChips`'s
  /// displayed hour ranges. `settings_screen.dart`'s `validateUsableWindow`
  /// stops a user from *saving* such a window, but this clamp is the
  /// engine's own defensive floor for any `UserConfig` row already saved
  /// before that guard existed -- the same "don't rely solely on an
  /// upstream guard staying correct forever" precedent as `_timeDiff`'s
  /// cycle #20 midnight-wrap fix (lib/models/models.dart) and
  /// `AiService._restoreFixedBlocks`'s cycle #23 self-enforcement.
  ///
  /// A window that runs past midnight (09:00–01:00) counts until its end on
  /// the next day (see [nextDayUntilOf]).
  static int usableMinutes(UserConfig cfg) {
    final s = ClockTime.fromTimeOfDay(cfg.usableStart).totalMinutes;
    return _usableEndOf(cfg) - s;
  }

  /// The usable window's end in minutes of the plan's day: past 1440 when
  /// the window runs past midnight.
  static int _usableEndOf(UserConfig cfg) {
    final s = ClockTime.fromTimeOfDay(cfg.usableStart).totalMinutes;
    final e = ClockTime.fromTimeOfDay(cfg.usableEnd).totalMinutes;
    return e < s ? e + 24 * 60 : (e == s ? s : e);
  }

  // ── Days that run past midnight ──────────────────────────────────────────
  //
  // With usable hours like 09:00–01:00, the time from midnight to 01:00
  // still belongs to the day that began at 09:00: its blocks are saved in
  // that day's plan with their clock times (00:30), and everything that
  // compares times reads them as minutes 1440 and up ([planMinute]), so they
  // come last in Hoy, and "today" stays that day until 01:00 ([planDay]).
  // A window that ends before midnight changes nothing.

  /// The last clock minute (00:00 = 0) that still belongs to the day before,
  /// for [cfg]'s usable hours; -1 when they end before midnight.
  static int nextDayUntilOf(UserConfig cfg) {
    final s = ClockTime.fromTimeOfDay(cfg.usableStart).totalMinutes;
    final e = ClockTime.fromTimeOfDay(cfg.usableEnd).totalMinutes;
    return e < s ? e : -1;
  }

  static int _nextDayUntil = -1;

  /// The [nextDayUntilOf] the helpers below use: set from the user's config
  /// whenever it is read or saved (UserConfigDao), and by the planner for
  /// the config it is given.
  static int get nextDayUntil => _nextDayUntil;

  static void useConfig(UserConfig cfg) => _nextDayUntil = nextDayUntilOf(cfg);

  /// Minutes from the plan day's midnight for a clock time (anything with
  /// `.hour`/`.minute`): a time from 00:00 up to [nextDayUntil] is after
  /// midnight, so 00:30 is 1470.
  static int planMinute(dynamic t) {
    final m = ClockTime.fromTimeOfDay(t).totalMinutes;
    return m <= _nextDayUntil ? m + 24 * 60 : m;
  }

  /// The day whose plan is going on at [now] (date only): the day before
  /// until the usable hours end after midnight.
  static DateTime planDay(DateTime now) {
    final day = DateTime(now.year, now.month, now.day);
    return planMinute(now) >= 24 * 60
        ? DateTime(day.year, day.month, day.day - 1)
        : day;
  }

  /// The moment a block's clock time [t] happens, for the plan of [day]:
  /// on the next date when it's past midnight ([planMinute]).
  static DateTime momentOn(DateTime day, dynamic t) {
    final m = planMinute(t);
    return DateTime(day.year, day.month, day.day, m ~/ 60, m % 60);
  }

  /// Where the parts of the day meet: morning runs until 14:00, afternoon
  /// until 20:00, and evening until the end of the usable window.
  static const slotAfternoonStart = ClockTime(14, 0);
  static const slotEveningStart = ClockTime(20, 0);

  /// The (start, end) a [slot] takes on a day, inside the usable window:
  /// morning = usableStart–14:00, afternoon = 14:00–20:00, evening =
  /// 20:00–usableEnd, all day = the whole window. Null when that part of the
  /// day falls outside the window (e.g. evening for a window ending at 19:00).
  static (ClockTime, ClockTime)? slotRange(EventSlot slot, UserConfig cfg) {
    final s = ClockTime.fromTimeOfDay(cfg.usableStart).totalMinutes;
    final e = _usableEndOf(cfg);
    final (from, to) = switch (slot) {
      EventSlot.morning => (s, slotAfternoonStart.totalMinutes),
      EventSlot.afternoon => (
          slotAfternoonStart.totalMinutes,
          slotEveningStart.totalMinutes
        ),
      EventSlot.evening => (slotEveningStart.totalMinutes, e),
      EventSlot.allDay => (s, e),
    };
    final start = from < s ? s : from;
    final end = to > e ? e : to;
    if (end <= start) return null;
    return (ClockTime(start ~/ 60, start % 60), ClockTime(end ~/ 60, end % 60));
  }

  /// Minutes an event reserves on its day: its slot's length when it has
  /// one, else its duration (0 when it has neither).
  static int eventMinutes(AnnualEvent e, UserConfig cfg) {
    final slot = e.slot;
    if (slot == null) return e.durationMinutes ?? 0;
    final range = slotRange(slot, cfg);
    if (range == null) return 0;
    return range.$2.totalMinutes - range.$1.totalMinutes;
  }

  /// Returns the (min, max) range of minutes the user should be "active"
  /// today, given their usable-day length and the chosen activation level.
  static (int min, int max) targetActiveMinutes(
      UserConfig cfg, ActivationLevel level) {
    final total = usableMinutes(cfg);
    return ((total * level.min).round(), (total * level.max).round());
  }
}
