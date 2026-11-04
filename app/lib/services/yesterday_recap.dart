import 'package:shared_preferences/shared_preferences.dart';

import '../models/models.dart';

/// One goal that moved forward yesterday.
class RecapItem {
  final String name;
  final String unit;

  /// Reps done yesterday, or for a logged value its change (always toward
  /// the goal).
  final double done;

  /// Where it stands now: an indicator's progress, an objective's value.
  final double now;
  final double target;

  /// Value logged before yesterday: set for an objective's own value
  /// (weight, time, ...), null for an indicator's reps.
  final double? before;

  /// How much closer yesterday brought it, in % (of the target for reps, of
  /// what was left to go for a logged value).
  final double closerPct;

  /// The goal an indicator belongs to and how far along it went yesterday,
  /// in % (the same average as [Objective.progressPct]). Set once per goal, on
  /// its last indicator that moved; null otherwise and for a logged value.
  final String? goalName;
  final double? goalBeforePct;
  final double? goalNowPct;

  /// The goal's color (ARGB, as Objective.color), for the marker next to
  /// the item's name.
  final int goalColor;

  const RecapItem({
    required this.name,
    required this.unit,
    required this.done,
    required this.now,
    required this.target,
    required this.closerPct,
    required this.goalColor,
    this.before,
    this.goalName,
    this.goalBeforePct,
    this.goalNowPct,
  });
}

/// "What you did yesterday": shown once, the first time the app opens each
/// day, and only when yesterday really moved a goal forward.
class YesterdayRecap {
  static const _seenKey = 'yesterday_recap_seen';

  static DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

  /// Yesterday's progress: the reps of every indicator block in
  /// [yesterdayPlan] that was done (all its reps, ticked or answered "Done"
  /// in the catch-up) or partly done (the reps entered as "Part"; skipped
  /// blocks count nothing), and every objective value logged yesterday that
  /// got closer to its goal than the last value before it.
  static List<RecapItem> build({
    required DayPlan? yesterdayPlan,
    required List<Objective> objectives,
    required DateTime today,
  }) {
    final yesterday = _dateOnly(today).subtract(const Duration(days: 1));
    final items = <RecapItem>[];

    final repsById = <int, double>{};
    for (final b in yesterdayPlan?.blocks ?? const <DayBlock>[]) {
      final id = b.metricId;
      if (id == null || b.isSkipped) continue;
      final reps = b.isDone ? b.reps : b.doneReps;
      if (reps == null || reps <= 0) continue;
      repsById[id] = (repsById[id] ?? 0) + reps;
    }
    for (final o in objectives) {
      final moved = o.metrics
          .where((m) => repsById[m.id] != null && m.target > 0)
          .toList();
      if (moved.isEmpty) continue;
      var goalBefore = 0.0;
      var goalNow = 0.0;
      for (final m in o.metrics) {
        goalNow += m.progressPct;
        if (m.target > 0) {
          goalBefore +=
              ((m.current - (repsById[m.id] ?? 0)) / m.target).clamp(0, 1);
        }
      }
      for (final m in moved) {
        final done = repsById[m.id]!;
        final last = identical(m, moved.last);
        items.add(RecapItem(
          name: m.name,
          unit: m.unit,
          done: done,
          now: m.current,
          target: m.target,
          closerPct: done / m.target * 100,
          goalColor: o.color,
          goalName: last ? o.name : null,
          goalBeforePct: last ? goalBefore / o.metrics.length * 100 : null,
          goalNowPct: last ? goalNow / o.metrics.length * 100 : null,
        ));
      }
    }

    for (final o in objectives) {
      double? before;
      double? after;
      for (final e in o.history) {
        final day = _dateOnly(e.date);
        if (day.isBefore(yesterday)) {
          before = e.value;
        } else if (day == yesterday) {
          after = e.value;
        }
      }
      if (before == null || after == null) continue;
      final gap = o.goal - before;
      final change = after - before;
      if (gap == 0 || change == 0 || change.sign != gap.sign) continue;
      items.add(RecapItem(
        name: o.name,
        unit: o.unit,
        done: change.abs(),
        now: after,
        target: o.goal,
        before: before,
        closerPct: (change / gap * 100).clamp(0, 100).toDouble(),
        goalColor: o.color,
      ));
    }
    return items;
  }

  /// True the first time it's asked on [today]; false after that.
  static Future<bool> firstOpenToday(DateTime today) async {
    final prefs = await SharedPreferences.getInstance();
    final key = _dateOnly(today).toIso8601String().substring(0, 10);
    if (prefs.getString(_seenKey) == key) return false;
    await prefs.setString(_seenKey, key);
    return true;
  }
}
