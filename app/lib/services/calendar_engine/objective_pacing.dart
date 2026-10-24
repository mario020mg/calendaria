import 'dart:math' as math;

import '../../l10n/l10n.dart';
import '../../models/models.dart';

/// One indicator's work for today: how many reps (units of [Metric.unit])
/// and how many minutes that takes. See [ObjectivePacing.planSessions].
class IndicatorSession {
  final Metric metric;

  /// Reps scheduled today. A whole number when [wholeReps]; otherwise a
  /// fraction, for indicators whose pace is under one rep a day (e.g. 0.3
  /// books), which are scheduled as a single block of partial progress.
  final double reps;

  final bool wholeReps;

  /// The [reps]' minutes on the practice curve, rounded up (see
  /// [Metric.minutesForReps]).
  final int minutes;

  /// Reps beyond [reps] the day may also hold: the plan fills the free time
  /// left over with them (see [ObjectivePacing.extraRepsToday]).
  final double extraReps;

  /// Sort key: most behind-pace first (see [ObjectivePacing.urgency]).
  final double urgency;

  const IndicatorSession({
    required this.metric,
    required this.reps,
    required this.wholeReps,
    required this.minutes,
    required this.urgency,
    this.extraReps = 0,
  });
}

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
  /// Strips the time-of-day component so every day-difference calculation
  /// below is plain calendar-date subtraction, never a raw wall-clock diff.
  ///
  /// FIX (cycle #32): real deadlines are always midnight (from
  /// `showDatePicker`), but real `today` arguments are always
  /// `DateTime.now()`, and real `Metric.startDate`/`Objective.history`
  /// entries are also always stamped with `DateTime.now()` (see
  /// `objective_form_screen.dart`'s `_IndicatorDraft.toMetric` and
  /// `objective_detail_screen.dart`'s `_addEntry`) -- i.e. they carry a live
  /// time-of-day too. `Duration.inDays` truncates toward zero, so diffing
  /// any of these directly (without normalizing first) silently discards up
  /// to a full day whenever the subtracted operand's time-of-day is later
  /// than the other side's: `requiredDailyPace` could report a deadline as
  /// already overdue up to ~24h before it actually was, and `_progressGap`
  /// could misjudge on/off-track status purely based on what time of day a
  /// metric happened to be logged at. Same bug class, same fix shape, as
  /// `annual_event_scheduler.dart`'s `eventsInPrepWindow` (cycle #18) and
  /// `ObjectiveCard`'s own `_motion` getter (`DateUtils.dateOnly`).
  static DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

  /// How many units per day are needed from today to hit the metric target.
  /// `double.infinity` signals overdue (deadline has passed with work left).
  static double requiredDailyPace(Metric ind, DateTime today) {
    final daysLeft =
        _dateOnly(ind.deadline).difference(_dateOnly(today)).inDays;
    if (daysLeft <= 0) return double.infinity;
    final remaining = ind.target - ind.current;
    if (remaining <= 0) return 0; // already done
    return remaining / daysLeft;
  }

  /// 0.0 = on track or ahead, up to 1.0 = unstarted with no time left.
  /// Kept as a secondary signal (e.g. for UI display or as a tiebreaker),
  /// but no longer used as the primary allocation weight — see class doc.
  /// [start] overrides the metric's own start date -- a later step of a
  /// step-by-step objective counts from `Objective.paceStartOf`.
  static double urgency(Metric ind, DateTime today, {DateTime? start}) =>
      _progressGap(
          target: ind.target,
          current: ind.current,
          start: start ?? ind.startDate,
          deadline: ind.deadline,
          today: today);

  /// Checkpoint-based "how far behind expected linear progress" gap, shared
  /// by the per-metric [urgency] above and the per-objective
  /// [isObjectiveOnTrack] below, so both report on-track status the same
  /// way instead of each screen inventing its own formula.
  /// 0.0 = on track or ahead, up to 1.0 = unstarted with no time left.
  static double _progressGap({
    required double target,
    required double current,
    required DateTime start,
    required DateTime deadline,
    required DateTime today,
  }) {
    if (target == 0) return 0.0; // guard: avoid NaN/Infinity downstream
    final startDate = _dateOnly(start);
    final totalDays = _dateOnly(deadline).difference(startDate).inDays;
    if (totalDays <= 0) return 1.0;
    final elapsed =
        _dateOnly(today).difference(startDate).inDays.clamp(0, totalDays);
    final expectedProgress = target * (elapsed / totalDays);
    final gap = expectedProgress - current;
    if (gap <= 0) return 0.0;
    return (gap / target).clamp(0.0, 1.0);
  }

  /// Whether the metric's current progress is at or ahead of the expected
  /// linear pace between its start date and deadline — the same signal
  /// `urgency` reports (0.0 = on track), exposed as a boolean for direct use
  /// in status chips/indicators.
  static bool isOnTrack(Metric ind, DateTime today, {DateTime? start}) =>
      urgency(ind, today, start: start) <= 0.0;

  /// A one-line, human-readable nudge for a metric that has fallen behind
  /// pace, or `null` when it's on track (or done — see [isOnTrack]).
  /// Reports the required daily pace via [requiredDailyPace] so the user
  /// knows exactly how much to increase by; for an overdue metric (where
  /// that pace is infinite) it reports the remaining amount instead.
  ///
  /// The text is in [l]'s language (the device's when omitted).
  static String? improvementSuggestion(Metric ind, DateTime today,
      {DateTime? start, AppLocalizations? l}) {
    if (isOnTrack(ind, today, start: start)) return null;
    final texts = l ?? deviceL10n();

    final pace = requiredDailyPace(ind, today);
    if (pace.isInfinite) {
      final remaining = ind.target - ind.current;
      final safeRemaining = remaining < 0 ? 0.0 : remaining;
      return texts.pacingOverdue(
          '${_fmtAmount(safeRemaining)} ${ind.unit}', ind.name);
    }
    return texts.pacingNeeded('${_fmtAmount(pace)} ${ind.unit}', ind.name);
  }

  static String _fmtAmount(double v) =>
      v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toStringAsFixed(1);

  /// Objective-level counterpart to [isOnTrack]: whether an objective's
  /// current progress (from its logged history) is at or ahead of the
  /// expected linear pace between its first logged entry and its deadline —
  /// the same checkpoint formula [urgency] uses for metrics, applied at the
  /// objective's own goal/deadline instead of a metric's target/deadline.
  ///
  /// Previously `ObjectiveCard` computed on-track status from recent
  /// day-over-day velocity instead, so the objectives list and an
  /// objective's own detail screen could disagree about whether the same
  /// objective was on track. Returns null when there isn't enough history
  /// yet to judge (mirrors `ObjectiveCard`'s prior "no chip" behavior).
  static bool? isObjectiveOnTrack(Objective objective, DateTime today) {
    if (objective.history.isEmpty) return null;
    final current = objective.currentValue;
    if (current == null) return null;
    final start = ([...objective.history]
          ..sort((a, b) => a.date.compareTo(b.date)))
        .first
        .date;
    return _progressGap(
          target: objective.goal,
          current: current,
          start: start,
          deadline: objective.deadline,
          today: today,
        ) <=
        0.0;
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
    // Overdue: treat as needing a capped, large-but-finite chunk of time
    // rather than infinite weight.
    final reps = _capToDailyLimit(ind, pace.isInfinite ? 3.0 : pace);
    return ind.minutesForReps(ind.levelOn(today), reps);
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
      for (final ind in m.metricsToWorkOn) {
        if (ind.current >= ind.target) continue; // done
        final needed = neededMinutesToday(ind, today);
        if (needed > 0) pending.add((ind: ind, needed: needed));
      }
    }

    if (pending.isEmpty || availableMinutes <= 0) return allocation;

    final totalNeeded = pending.fold(0.0, (s, p) => s + p.needed);

    // If everyone's needs fit within the available time, give each metric
    // exactly what it needs rather than the full budget.
    final budget = totalNeeded < availableMinutes
        ? totalNeeded
        : availableMinutes.toDouble();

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
      ..sort(
          (a, b) => (shares[b] - floors[b]).compareTo(shares[a] - floors[a]));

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
  static int recommendedMinutesToday(
      List<Objective> objectives, DateTime today) {
    var total = 0.0;
    for (final m in objectives) {
      for (final ind in m.metricsToWorkOn) {
        total += neededMinutesToday(ind, today);
      }
    }
    return total.ceil();
  }

  // ── Reps-based sessions ────────────────────────────────────────────────

  /// Reps [ind] needs today to stay on pace: the remaining amount spread over
  /// the days left, rounded up to a whole rep (2.4/day -> 3; 0.3/day -> 1),
  /// never more than what's left. Only whole reps are scheduled: the one
  /// exception is the very end of the target, when what's left is itself a
  /// fraction (e.g. the last 0.5 km of a 10.5 km target).
  ///
  /// [doneToday] is what was already logged today from earlier blocks. The
  /// pace is taken from the start-of-day amount (remaining + doneToday), so
  /// re-planning midday doesn't re-spread the day's own finished reps, and
  /// the result is what's still left to do today.
  ///
  /// [Metric.maxRepsPerDay] caps the day ("once a day" = 1), even when the
  /// pace asks for more: the target then simply finishes later.
  static double repsNeededToday(Metric ind, DateTime today,
      {double doneToday = 0}) {
    final remaining = ind.remaining + doneToday;
    if (remaining <= 0) return 0;
    final daysLeft =
        _dateOnly(ind.deadline).difference(_dateOnly(today)).inDays;
    // Due today or overdue: everything that's left.
    final pace = daysLeft <= 0 ? remaining : remaining / daysLeft;
    final forToday = _capToDailyLimit(
        ind, math.min(math.max(pace.ceilToDouble(), 1.0), remaining));
    final left = forToday - doneToday;
    return left > 0 ? left : 0;
  }

  /// Reps [ind] could do today on top of [repsNeededToday], to get ahead
  /// when the day has free time left: the rest of the target, never past
  /// [Metric.maxRepsPerDay] ("once a day" = none). Whole reps, unless they
  /// finish the target (its last fraction, like [repsNeededToday]).
  static double extraRepsToday(Metric ind, DateTime today,
      {double doneToday = 0}) {
    final needed = repsNeededToday(ind, today, doneToday: doneToday);
    final rest = ind.remaining - needed;
    if (rest <= 1e-9) return 0;
    final max = ind.maxRepsPerDay;
    if (max == null || max <= 0) return rest;
    final room = math.min(rest, max - doneToday - needed);
    if (room <= 1e-9) return 0;
    return room >= rest - 1e-9 ? rest : (room + 1e-9).floorToDouble();
  }

  /// [reps] no higher than [Metric.maxRepsPerDay] (null or 0 = no limit).
  static double _capToDailyLimit(Metric ind, double reps) {
    final max = ind.maxRepsPerDay;
    return max == null || max <= 0 ? reps : math.min(reps, max);
  }

  static bool _isWhole(double v) => (v - v.roundToDouble()).abs() < 1e-9;

  /// The day each indicator would reach its target if, from [today] on,
  /// every day's reps ([repsNeededToday]) get done: keyed by [Metric.id].
  /// Step-by-step objectives only advance their current step, so a later
  /// step starts the day after the one before it finishes. Indicators
  /// already done, unsaved (no id) or without a time per rep are left out.
  /// Looks at most [maxDays] ahead.
  static Map<int, DateTime> projectFinishDates(
    List<Objective> objectives,
    DateTime today, {
    int maxDays = 3650,
  }) {
    final start = _dateOnly(today);
    final current = <int, double>{
      for (final o in objectives)
        for (final m in o.metrics)
          if (m.id != null) m.id!: m.current,
    };
    final finish = <int, DateTime>{};
    final pending = {
      for (final o in objectives)
        for (final m in o.metrics)
          if (m.id != null && !m.isDone && m.timePerAction > 0) m.id!,
    };

    for (var d = 0; d < maxDays && pending.isNotEmpty; d++) {
      final day = DateTime(start.year, start.month, start.day + d);
      for (final o in objectives) {
        // This day's state of the objective, for its current step.
        final sim = o.copyWith(metrics: [
          for (final m in o.metrics)
            m.id == null ? m : m.copyWith(current: current[m.id]),
        ]);
        for (final m in sim.metricsToWorkOn) {
          final id = m.id;
          if (id == null || !pending.contains(id)) continue;
          current[id] = m.current + repsNeededToday(m, day);
          if (current[id]! >= m.target - 1e-9) {
            finish[id] = day;
            pending.remove(id);
          }
        }
      }
    }
    return finish;
  }

  /// Today's indicator sessions, most urgent first: each indicator gets
  /// the full reps its pace needs today ([repsNeededToday]), plus the
  /// [IndicatorSession.extraReps] free time may hold (an indicator already
  /// on pace today still gets a 0-rep session for those). When they take
  /// longer than the free time, the least urgent reps don't make it into the
  /// plan, which says so (see `AiContextBuilder.buildContext`).
  /// [doneToday] maps [Metric.id] to reps already done today. A
  /// step-by-step objective only contributes its current step
  /// (`Objective.metricsToWorkOn`); later steps wait until it's done.
  static List<IndicatorSession> planSessions(
    List<Objective> objectives,
    DateTime today, {
    Map<int, double> doneToday = const {},
  }) {
    final sessions = <IndicatorSession>[];
    for (final o in objectives) {
      for (final ind in o.metricsToWorkOn) {
        if (ind.timePerAction <= 0) continue; // no way to size a block
        final done = doneToday[ind.id] ?? 0;
        final reps = repsNeededToday(ind, today, doneToday: done);
        final extra = extraRepsToday(ind, today, doneToday: done);
        // On the practice curve, from how practised the user is today:
        // steady practice makes reps quicker, days off make them slower
        // again (Metric.learningRate, Metric.levelOn).
        final level = ind.levelOn(today);
        final minutes =
            math.max(0, (ind.minutesForReps(level, reps) - 1e-9).ceil());
        if (minutes <= 0 && ind.minutesForReps(level + reps, extra) < 1) {
          continue;
        }
        sessions.add(IndicatorSession(
          metric: ind,
          reps: reps,
          wholeReps: reps >= 1 && _isWhole(reps),
          minutes: minutes,
          urgency: urgency(ind, today, start: o.paceStartOf(ind)),
          extraReps: extra,
        ));
      }
    }
    sessions.sort((a, b) => b.urgency.compareTo(a.urgency));
    return sessions;
  }
}
