import '../models/models.dart';

/// Finds and windows `AnnualEvent`s relative to a given date: which events
/// fall on the date, which are coming up within their prep window, which
/// have post-actions still due, and whether any of them force a minimum
/// activation level for the day.
class AnnualEventScheduler {
  static List<AnnualEvent> eventsOnDate(List<AnnualEvent> events, DateTime d) =>
      events.where((e) => e.month == d.month && e.day == d.day).toList();

  static List<({AnnualEvent event, int daysUntil})> eventsInPrepWindow(
      List<AnnualEvent> events, DateTime d) {
    final result = <({AnnualEvent event, int daysUntil})>[];
    for (final e in events) {
      var eventDate = e.dateForYear(d.year);
      if (eventDate.isBefore(d)) eventDate = e.dateForYear(d.year + 1);
      final delta = eventDate.difference(d).inDays;
      if (delta > 0 && delta <= e.prepDays) {
        result.add((event: e, daysUntil: delta));
      }
    }
    return result;
  }

  /// Post-actions still inside their deadline window, evaluated per-action
  /// at minute precision rather than day precision.
  ///
  /// FIX vs the original implementation:
  /// - `deadlineHours` is now compared against an actual deadline instant
  ///   (`eventDate + deadlineHours`), so a 6-hour post-action is no longer
  ///   invisible on the event's own day (`daysSince > 0` previously
  ///   excluded "today" entirely) and no longer stays "due" for an extra,
  ///   unexplained day (`maxDays + 1`).
  /// - Each post-action is filtered individually against its own deadline,
  ///   instead of including/excluding the *whole event's* post-action list
  ///   based on the single longest deadline among them. Previously a 6-hour
  ///   action could still show up a day after its real deadline just
  ///   because a sibling action on the same event had a 48-hour deadline.
  /// - `PostEventAction.deadlineHours` is a `double` (e.g. `6.5`), so the
  ///   offset is built from minutes rather than `Duration(hours: ...)`,
  ///   which requires an `int` and would either fail to compile or silently
  ///   truncate fractional hours.
  static List<({AnnualEvent event, List<PostEventAction> due})>
      eventsNeedingPostActions(List<AnnualEvent> events, DateTime now) {
    final result = <({AnnualEvent event, List<PostEventAction> due})>[];
    for (final e in events) {
      if (e.postActions.isEmpty) continue;

      var eventDate = e.dateForYear(now.year);
      if (eventDate.isAfter(now)) eventDate = e.dateForYear(now.year - 1);
      if (!now.isAfter(eventDate)) continue; // event hasn't happened yet

      final due = e.postActions.where((p) {
        final deadline =
            eventDate.add(Duration(minutes: (p.deadlineHours * 60).round()));
        return now.isBefore(deadline);
      }).toList();

      if (due.isNotEmpty) result.add((event: e, due: due));
    }
    return result;
  }

  /// The highest minimum activation level forced by any event happening
  /// today or inside its prep window.
  static ActivationLevel? computeForcedMin(
      List<AnnualEvent> events, DateTime d) {
    ActivationLevel? forced;
    for (final e in [
      ...eventsOnDate(events, d),
      ...eventsInPrepWindow(events, d).map((r) => r.event)
    ]) {
      if (e.minActivation != null) {
        forced = forced == null || e.minActivation!.index > forced.index
            ? e.minActivation!
            : forced;
      }
    }
    return forced;
  }
}
