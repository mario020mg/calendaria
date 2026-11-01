import '../../models/models.dart';

import 'annual_event_scheduler.dart';
import 'objective_pacing.dart';
import 'time_utils.dart';

/// How hard it is to reach every unfinished indicator by its deadline.
enum DifficultyLevel {
  easy('Fácil'),
  moderate('Moderada'),
  hard('Difícil'),
  veryHard('Muy difícil'),
  unreachable('Inalcanzable');

  final String label;
  const DifficultyLevel(this.label);
}

/// The numbers behind a [DifficultyLevel], so the UI can explain it.
class DifficultyReport {
  final DifficultyLevel level;

  /// Work left over free time until the tightest deadline: 0.5 means the
  /// indicators need half of the free time until then, over 1 means they
  /// don't fit. Infinite when a deadline has no free time before it.
  final double load;

  /// Average minutes a day the work due by [tightestDeadline] needs from
  /// today until then. With [freeMinutesPerDay] it explains [load]:
  /// needed / free = load.
  final int neededMinutesPerDay;

  /// Average minutes a day left for the indicators from today until
  /// [tightestDeadline], once the fixed week schedule and events are taken
  /// out.
  final int freeMinutesPerDay;

  /// Events from today until the last deadline, and the minutes those with a
  /// duration or a slot reserve.
  final int eventCount;
  final int eventMinutes;

  /// Indicators whose deadline has already passed with work left.
  final int overdueCount;

  /// The deadline where [load] is highest, and the last deadline.
  final DateTime tightestDeadline;
  final DateTime lastDeadline;

  const DifficultyReport({
    required this.level,
    required this.load,
    required this.neededMinutesPerDay,
    required this.freeMinutesPerDay,
    required this.eventCount,
    required this.eventMinutes,
    required this.overdueCount,
    required this.tightestDeadline,
    required this.lastDeadline,
  });
}

/// Rates how hard all the objectives are, looking at the same things a day
/// plan does (see [PlanBreakdown]), but for every day until the deadlines:
///  1. the time each day has, at the default activation level (or the one an
///     event forces);
///  2. the time the indicators still need (remaining reps × minutes per rep);
///  3. the fixed week schedule and the events with a duration or a slot
///     (see [TimeUtils.eventMinutes]), taken out of each day's time.
/// The load is checked at every deadline -- work due by then over free time
/// until then -- and the highest one sets the level, so an early, crowded
/// deadline isn't hidden by a late, relaxed one.
class ObjectiveDifficulty {
  static DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

  /// The template a day's plan starts from: the first one with blocks on
  /// that weekday (0 = Monday), else the first one.
  static WeekTemplate? templateForDay(List<WeekTemplate> templates, int dow) {
    if (templates.isEmpty) return null;
    return templates.firstWhere((t) => t.blocksForDay(dow).isNotEmpty,
        orElse: () => templates.first);
  }

  /// Minutes a date leaves for indicators, the way [PlanBreakdown.freeMinutes]
  /// counts them for a plan.
  static int freeMinutesOn(
    DateTime date, {
    required UserConfig cfg,
    required List<WeekTemplate> templates,
    required List<AnnualEvent> events,
  }) {
    var level = cfg.defaultActivation;
    final forced = AnnualEventScheduler.computeForcedMin(events, date);
    if (forced != null && level.index < forced.index) level = forced;
    final (_, maxActive) = TimeUtils.targetActiveMinutes(cfg, level);
    final dow = date.weekday - 1;
    final fixed = (templateForDay(templates, dow)?.blocksForDay(dow) ??
            const <TemplateBlock>[])
        .fold(0, (s, b) => s + b.durationMinutes);
    final eventMinutes = AnnualEventScheduler.eventsOnDate(events, date)
        .fold(0, (s, e) => s + TimeUtils.eventMinutes(e, cfg));
    final free = maxActive - fixed - eventMinutes;
    return free < 0 ? 0 : free;
  }

  /// Null when no indicator has work left.
  static DifficultyReport? assess({
    required List<Objective> objectives,
    required UserConfig cfg,
    required List<WeekTemplate> templates,
    required List<AnnualEvent> events,
    required DateTime today,
  }) {
    final start = _dateOnly(today);
    final metrics = [
      for (final o in objectives)
        for (final m in o.metrics)
          if (!m.isDone && m.timePerAction > 0) m,
    ];
    if (metrics.isEmpty) return null;

    // Work (minutes) due by each deadline; a passed deadline counts as today.
    final workByDeadline = <DateTime, double>{};
    var overdue = 0;
    for (final m in metrics) {
      var deadline = _dateOnly(m.deadline);
      if (!deadline.isAfter(start)) {
        overdue++;
        deadline = start;
      }
      workByDeadline[deadline] = (workByDeadline[deadline] ?? 0) +
          m.minutesForReps(m.levelOn(start), m.remaining);
    }
    final deadlines = workByDeadline.keys.toList()..sort();
    final lastDeadline = deadlines.last;

    // Free time and events on every day from today to the last deadline
    // (the deadline day itself isn't counted, as in ObjectivePacing).
    final freeByDay = <int>[];
    var eventCount = 0;
    var eventMinutes = 0;
    for (var d = start;
        d.isBefore(lastDeadline);
        d = DateTime(d.year, d.month, d.day + 1)) {
      freeByDay.add(
          freeMinutesOn(d, cfg: cfg, templates: templates, events: events));
      for (final e in AnnualEventScheduler.eventsOnDate(events, d)) {
        eventCount++;
        eventMinutes += TimeUtils.eventMinutes(e, cfg);
      }
    }

    var worstLoad = 0.0;
    var tightest = lastDeadline;
    var tightestWork = 0.0;
    var tightestFree = 0;
    var tightestDays = 0;
    var workDue = 0.0;
    for (final deadline in deadlines) {
      workDue += workByDeadline[deadline]!;
      final days = deadline.difference(start).inDays;
      final free = freeByDay.take(days).fold(0, (s, m) => s + m);
      final load = free == 0 ? double.infinity : workDue / free;
      if (load > worstLoad) {
        worstLoad = load;
        tightest = deadline;
        tightestWork = workDue;
        tightestFree = free;
        tightestDays = days;
      }
    }

    return DifficultyReport(
      level: overdue > 0 ? DifficultyLevel.unreachable : levelFor(worstLoad),
      load: worstLoad,
      // Both over the same days as the load, so the card's numbers add up.
      neededMinutesPerDay: tightestDays == 0
          ? ObjectivePacing.recommendedMinutesToday(objectives, today)
          : (tightestWork / tightestDays).ceil(),
      freeMinutesPerDay:
          tightestDays == 0 ? 0 : (tightestFree / tightestDays).round(),
      eventCount: eventCount,
      eventMinutes: eventMinutes,
      overdueCount: overdue,
      tightestDeadline: tightest,
      lastDeadline: lastDeadline,
    );
  }

  /// Minutes a day a new goal could get until [until]: the average free
  /// time per day (as [freeMinutesOn] counts it) minus what the existing
  /// objectives' indicators need a day to stay on pace. Never below 0.
  static int spareMinutesPerDay({
    required List<Objective> objectives,
    required UserConfig cfg,
    required List<WeekTemplate> templates,
    required List<AnnualEvent> events,
    required DateTime today,
    required DateTime until,
  }) {
    final start = _dateOnly(today);
    final end = _dateOnly(until);
    var days = 0;
    var free = 0;
    for (var d = start;
        d.isBefore(end) && days < 366;
        d = DateTime(d.year, d.month, d.day + 1)) {
      free += freeMinutesOn(d, cfg: cfg, templates: templates, events: events);
      days++;
    }
    if (days == 0) {
      free =
          freeMinutesOn(start, cfg: cfg, templates: templates, events: events);
      days = 1;
    }
    final spare = free / days -
        ObjectivePacing.recommendedMinutesToday(objectives, today);
    return spare < 0 ? 0 : spare.round();
  }

  static DifficultyLevel levelFor(double load) {
    if (load <= 0.4) return DifficultyLevel.easy;
    if (load <= 0.7) return DifficultyLevel.moderate;
    if (load <= 0.9) return DifficultyLevel.hard;
    if (load <= 1.0) return DifficultyLevel.veryHard;
    return DifficultyLevel.unreachable;
  }
}
