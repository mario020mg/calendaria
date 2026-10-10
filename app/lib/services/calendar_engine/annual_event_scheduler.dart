import '../../models/models.dart';

/// Finds and windows `AnnualEvent`s relative to a given date: which events
/// fall on the date, which are coming up within their prep window, which
/// have post-actions still due, and whether any of them force a minimum
/// activation level for the day.
class AnnualEventScheduler {
  /// FIX (cycle #19): matching on the event's raw `.month`/`.day` fields
  /// meant a Feb-29 event could never equal any real calendar date in a
  /// non-leap year (there's no Feb 29 to match), so its "today" trigger
  /// silently never fired 3 years out of 4. Matching against
  /// `AnnualEvent.dateForYear`'s resolved date (which clamps to Feb 28 in a
  /// non-leap year) keeps this consistent with `eventsInPrepWindow`/
  /// `computeForcedMin` below, which already go through `dateForYear`.
  ///
  /// The year is compared too: an annual event always resolves into
  /// `d.year`, while a one-off event resolves to its own year, so it
  /// matches only on its exact date.
  static List<AnnualEvent> eventsOnDate(List<AnnualEvent> events, DateTime d) =>
      events.where((e) {
        final resolved = e.dateForYear(d.year);
        return resolved.year == d.year &&
            resolved.month == d.month &&
            resolved.day == d.day;
      }).toList();

  /// FIX vs the original implementation: `eventDate` (from
  /// `AnnualEvent.dateForYear`) is always midnight, but real callers pass
  /// `DateTime.now()`, which carries an actual time-of-day. Diffing
  /// `eventDate` directly against that non-midnight `d` made
  /// `eventDate.difference(d).inDays` truncate towards zero, so an event
  /// exactly one calendar day away computed `delta == 0` any time after
  /// midnight today and was silently dropped by the `delta > 0` check --
  /// meaning an imminent event's prep window (and any minimum activation
  /// level it forces via `computeForcedMin`) could fail to kick in on
  /// "tomorrow". Comparing against a date-only version of `d` fixes this.
  static List<({AnnualEvent event, int daysUntil})> eventsInPrepWindow(
      List<AnnualEvent> events, DateTime d) {
    final today = DateTime(d.year, d.month, d.day);
    final result = <({AnnualEvent event, int daysUntil})>[];
    for (final e in events) {
      var eventDate = e.dateForYear(today.year);
      if (eventDate.isBefore(today)) {
        eventDate = e.dateForYear(today.year + 1);
      }
      final delta = eventDate.difference(today).inDays;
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
