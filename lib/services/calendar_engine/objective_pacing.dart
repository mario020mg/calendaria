import '../models/models.dart';

/// Computes how urgently each metric needs work today, and distributes
/// available minutes across metrics accordingly.
///
/// FIX vs the original implementation: the old code had two unrelated
/// formulas answering overlapping questions —
///   - `recommendedMinutesToday` used `_requiredDailyPace`
///     ((target - current) / daysLeft), a real time-aware pace calculation.
///   - `allocateMinutesToIndicators` used `_urgency`
///     (gap / target, with NO time dimension), so two metrics with the same
///     shortfall got equal weight even if one was due tomorrow and the
///     other in two months.
/// Both numbers were then handed to the same AI prompt, where they could
/// flatly contradict each other. This version drives allocation off the
/// same pace-based "minutes actually needed today" figure that
/// `recommendedMinutesToday` reports, so the two stay consistent.
class ObjectivePacing {
  /// How many units per day are needed from today to hit the metric target.
  /// `double.infinity` signals overdue (deadline has passed with work left).
  static double requiredDailyPace(Metric ind, DateTime today) {
    final daysLeft = ind.deadline.difference(today).inDays;
    if (daysLeft <= 0) return double.infinity;
    final remaining = ind.target - ind.current;
    if (remaining <= 0) return 0; // already done
    return remaining / daysLeft;
  }

  /// 0.0 = on track or ahead, up to 1.0 = unstarted with no time left.
  /// Kept as a secondary signal (e.g. for UI display or as a tiebreaker),
  /// but no longer used as the primary allocation weight — see class doc.
  static double urgency(Metric ind, DateTime today) {
    if (ind.target == 0) return 0.0; // guard: avoid NaN/Infinity downstream
    final totalDays = ind.deadline.difference(ind.startDate).inDays;
    if (totalDays <= 0) return 1.0;
    final elapsed = today.difference(ind.startDate).inDays.clamp(0, totalDays);
    final expectedProgress = ind.target * (elapsed / totalDays);
    final gap = expectedProgress - ind.current;
    if (gap <= 0) return 0.0;
    return (gap / ind.target).clamp(0.0, 1.0);
  }

  /// Minutes of work this metric genuinely needs *today* to stay on pace,
  /// derived from the same pace calculation `recommendedMinutesToday` uses
  /// (rather than a separate, time-blind urgency heuristic).
  ///
  /// Overdue metrics are capped rather than weighted as `infinity`, so one
  /// overdue metric doesn't swallow 100% of the available time and starve
  /// everything else.
  static double neededMinutesToday(Metric ind, DateTime today) {
    if (ind.current >= ind.target) return 0.0; // done
    final pace = requiredDailyPace(ind, today);
    if (pace.isInfinite) {
      // Overdue: treat as needing a capped, large-but-finite chunk of time
      // rather than infinite weight.
      return ind.timePerAction.toDouble() * 3;
    }
    return pace * ind.timePerAction;
  }

  /// Distributes [availableMinutes] across metrics weighted by how many
  /// minutes each genuinely needs today. Metrics that are done are skipped.
  ///
  /// Uses a largest-remainder allocation so the returned minutes sum
  /// exactly to `availableMinutes` (or to the total need, if that's
  /// smaller) — the original `.round()`-per-item approach could drift from
  /// the stated budget as more metrics were added.
  static Map<String, int> allocateMinutesToIndicators(
      List<Objective> objectives, DateTime today, int availableMinutes) {
    final allocation = <String, int>{};

    final pending = <({Metric ind, double needed})>[];
    for (final m in objectives) {
      for (final ind in m.metrics) {
        if (ind.current >= ind.target) continue; // done
        final needed = neededMinutesToday(ind, today);
        if (needed > 0) pending.add((ind: ind, needed: needed));
      }
    }

    if (pending.isEmpty || availableMinutes <= 0) return allocation;

    final totalNeeded = pending.fold(0.0, (s, p) => s + p.needed);

    // If everyone's needs fit within the available time, give each metric
    // exactly what it needs rather than the full budget.
    final budget =
        totalNeeded < availableMinutes ? totalNeeded : availableMinutes.toDouble();

    // Largest-remainder method: take the floor of each fair share, then
    // distribute the leftover minutes (from rounding) to the items with the
    // largest fractional remainder, so the total matches `budget` exactly.
    final shares = pending
        .map((p) => budget * (p.needed / totalNeeded))
        .toList(growable: false);
    final floors = shares.map((s) => s.floor()).toList(growable: false);
    var distributed = floors.fold(0, (s, v) => s + v);
    var remainder = budget.floor() - distributed;

    final order = List<int>.generate(pending.length, (i) => i)
      ..sort((a, b) => (shares[b] - floors[b]).compareTo(shares[a] - floors[a]));

    final minutes = List<int>.from(floors);
    for (var i = 0; i < order.length && remainder > 0; i++, remainder--) {
      minutes[order[i]] += 1;
    }

    // Keyed by `ind.engineId` (a String — `id?.toString() ?? name`, already
    // defined on Metric for exactly this purpose). The original code keyed
    // this map by `engineId` when writing but read it back by `ind.id`
    // (an `int?`) in the context builder — against a `Map<String, int>`,
    // that read always missed, since `Map.[]` accepts `Object?` and an int
    // never equals a String key. Every metric silently showed
    // `allocated_minutes_today: 0` regardless of what was allocated.
    // Using `engineId` consistently on both sides fixes that.
    for (var i = 0; i < pending.length; i++) {
      if (minutes[i] > 0) allocation[pending[i].ind.engineId] = minutes[i];
    }

    return allocation;
  }

  /// Total minutes the user should work today across all behind-pace
  /// metrics. This is now exactly `sum(neededMinutesToday)`, kept as its
  /// own method since it's surfaced separately as the "recommended hours"
  /// figure (and used to size warnings) independent of how it's later
  /// allocated/clamped against available time.
  static int recommendedMinutesToday(List<Objective> objectives, DateTime today) {
    var total = 0.0;
    for (final m in objectives) {
      for (final ind in m.metrics) {
        total += neededMinutesToday(ind, today);
      }
    }
    return total.ceil();
  }
}
