import '../../models/models.dart';

/// A goal's indicator: one part of the goal tree right under the goal
/// ("Maths ready by 20 Jan"). Something to get done by a date, and its job
/// is to say whether the user is falling behind.
///
/// Worked out from the stored counters ([Metric]s, shown to the user as the
/// indicator's tasks): those whose top join ([Metric.groups]'s last) is the
/// same make one indicator; a counter hanging straight from the goal is an
/// indicator on its own. Nothing extra is stored.
class GoalIndicator {
  /// The join's title, or the task's own (see [GoalIndicators.taskTitle]).
  final String title;

  /// The tasks under it, in the goal's order.
  final List<Metric> tasks;

  /// The latest deadline of its [tasks].
  final DateTime deadline;

  /// 0–1: how far the tasks are, each weighted by how long it takes.
  final double progress;

  /// 0–1: where [progress] should be today, from each task's straight line
  /// between when its pace starts ([Objective.paceStartOf]) and its
  /// deadline, with the same weights.
  final double expected;

  /// Every task is a later step of a step-by-step goal that can't start yet.
  final bool isLocked;

  /// How much behind [expected] still counts as on track: one day's worth.
  final double margin;

  const GoalIndicator({
    required this.title,
    required this.tasks,
    required this.deadline,
    required this.progress,
    required this.expected,
    required this.isLocked,
    required this.margin,
  });

  bool get isDone => tasks.every((m) => m.isDone);

  /// Behind its pace by more than a day's worth (never when done or locked).
  bool get isBehind => !isDone && !isLocked && expected - progress > margin;

  /// How far behind, in whole percent of the indicator (0 when not behind).
  int get behindPercent =>
      isBehind ? ((expected - progress) * 100).ceil().clamp(1, 100) : 0;
}

class GoalIndicators {
  GoalIndicators._();

  static DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

  /// What a task is called for the user: the tree part it came from (its
  /// last milestone, at the target, is the part's name), or the counter's
  /// own name when it has no tree.
  static String taskTitle(Metric m) {
    for (final s in m.milestones.reversed) {
      if (s.at >= m.target && s.title.trim().isNotEmpty) return s.title.trim();
    }
    return m.name;
  }

  /// A plan block's title with its task in place of the counter's name
  /// ("3 × Problems solved" → "3 × Past-exam problems, chapter 3"),
  /// keeping the rep count. [description] as it is when [m] is null, has no
  /// tree part, or the text doesn't name it.
  static String blockTitle(String description, Metric? m) {
    if (m == null) return description;
    final task = taskTitle(m);
    if (task == m.name || !description.contains(m.name)) return description;
    return description.replaceFirst(m.name, task);
  }

  /// Whether [m] is done once ("Sign up for the exam"): a target of 1, so
  /// it's ticked rather than counted.
  static bool isOneTime(Metric m) => m.target == 1;

  /// Which indicator [m] belongs to: its top join, or itself.
  static String _keyOf(Metric m) => m.groups.isEmpty
      ? '#${m.id ?? m.name}'
      : m.groups.last.trim().toLowerCase();

  /// How much [m] counts within its indicator: the minutes it takes in all.
  static double _weight(Metric m) {
    final w = m.minutesForReps(0, m.target);
    return w.isFinite && w > 0 ? w : 1;
  }

  /// [m]'s expected share done on [today] (0–1), on a straight line from
  /// [start] to its deadline.
  static double _expectedOf(Metric m, DateTime start, DateTime today) {
    final from = _day(start);
    final total = _day(m.deadline).difference(from).inDays;
    final elapsed = _day(today).difference(from).inDays;
    if (total <= 0) return elapsed >= 0 ? 1 : 0;
    return (elapsed / total).clamp(0.0, 1.0);
  }

  /// [o]'s indicators on [today], in the order their first task comes.
  static List<GoalIndicator> of(Objective o, DateTime today) {
    final byKey = <String, List<Metric>>{};
    for (final m in o.metrics) {
      (byKey[_keyOf(m)] ??= []).add(m);
    }
    return [
      for (final tasks in byKey.values) _make(o, tasks, today),
    ];
  }

  /// The indicator [m] belongs to in [o], or null when [m] isn't one of
  /// [o]'s counters.
  static GoalIndicator? forMetric(Objective o, Metric m, DateTime today) {
    final key = _keyOf(m);
    final tasks = [
      for (final t in o.metrics)
        if (_keyOf(t) == key) t
    ];
    return tasks.isEmpty ? null : _make(o, tasks, today);
  }

  static GoalIndicator _make(Objective o, List<Metric> tasks, DateTime today) {
    final first = tasks.first;
    var total = 0.0, done = 0.0, expected = 0.0;
    var deadline = first.deadline;
    var start = o.paceStartOf(first);
    for (final m in tasks) {
      final w = _weight(m);
      final s = o.paceStartOf(m);
      total += w;
      done += w * m.progressPct;
      expected += w * _expectedOf(m, s, today);
      if (m.deadline.isAfter(deadline)) deadline = m.deadline;
      if (s.isBefore(start)) start = s;
    }
    final days = _day(deadline).difference(_day(start)).inDays;
    return GoalIndicator(
      title: first.groups.isEmpty ? taskTitle(first) : first.groups.last,
      tasks: tasks,
      deadline: deadline,
      progress: done / total,
      expected: expected / total,
      isLocked: tasks.every(o.isLocked),
      margin: days <= 0 ? 0 : 1 / days,
    );
  }

  /// Whether any of [o]'s indicators is behind on [today]; null when it has
  /// no counters (the goal's own logged value says then).
  static bool? anyBehind(Objective o, DateTime today) =>
      o.metrics.isEmpty ? null : of(o, today).any((i) => i.isBehind);
}
