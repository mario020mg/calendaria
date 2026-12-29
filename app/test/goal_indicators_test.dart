import 'package:ai_calendar/models/models.dart';
import 'package:ai_calendar/services/calendar_engine/goal_indicators.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Metric task(
    int id, {
    double current = 0,
    double target = 10,
    double minutes = 30,
    List<String> groups = const [],
    List<Milestone> milestones = const [],
    DateTime? start,
    DateTime? deadline,
  }) =>
      Metric(
        id: id,
        ObjectiveId: 1,
        name: 'Counter $id',
        unit: 'reps',
        actionDescription: '',
        target: target,
        current: current,
        startDate: start ?? DateTime(2030, 1, 1),
        deadline: deadline ?? DateTime(2030, 1, 11),
        timePerAction: minutes,
        groups: groups,
        milestones: milestones,
      );

  Objective goal(List<Metric> metrics, {bool sequential = false}) => Objective(
        id: 1,
        name: 'Pass first year',
        unit: '',
        goal: 1,
        deadline: DateTime(2030, 2, 1),
        metrics: metrics,
        sequential: sequential,
      );

  test('tasks under the same top join make one indicator', () {
    final o = goal([
      task(1, groups: ['Practice', 'Maths ready']),
      task(2, groups: ['Maths ready']),
      task(3, groups: ['Physics ready']),
      task(4),
    ]);
    final list = GoalIndicators.of(o, DateTime(2030, 1, 1));
    expect(list.map((i) => i.title),
        ['Maths ready', 'Physics ready', 'Counter 4']);
    expect(list.first.tasks.map((m) => m.id), [1, 2]);
  });

  test('a task is called by its tree part', () {
    final m = task(1, milestones: [
      const Milestone(at: 5, title: 'Half the problems'),
      const Milestone(at: 10, title: 'Past-exam problems, chapter 3'),
    ]);
    expect(GoalIndicators.taskTitle(m), 'Past-exam problems, chapter 3');
    expect(GoalIndicators.taskTitle(task(2)), 'Counter 2');
    final alone = GoalIndicators.of(goal([m]), DateTime(2030, 1, 1)).single;
    expect(alone.title, 'Past-exam problems, chapter 3');
  });

  test('progress is weighted by how long each task takes', () {
    // A 10-minute job done, 10 × 60-minute practice untouched.
    final o = goal([
      task(1, current: 1, target: 1, minutes: 10, groups: ['G']),
      task(2, target: 10, minutes: 60, groups: ['G']),
    ]);
    final i = GoalIndicators.of(o, DateTime(2030, 1, 1)).single;
    expect(i.progress, closeTo(10 / 610, 1e-9));
  });

  test('behind only by more than a day', () {
    final today = DateTime(2030, 1, 6); // half way through 10 days
    GoalIndicator at(double current) =>
        GoalIndicators.of(goal([task(1, current: current)]), today).single;
    expect(at(5).isBehind, isFalse);
    expect(at(4.5).isBehind, isFalse); // half a day late
    expect(at(3).isBehind, isTrue);
    expect(at(3).behindPercent, 20);
    expect(at(10).isBehind, isFalse);
  });

  test('a later step is not behind before the one ahead of it is due', () {
    final o = goal([
      task(1, current: 10, deadline: DateTime(2030, 1, 11), groups: ['A']),
      task(2, deadline: DateTime(2030, 1, 21), groups: ['B']),
    ], sequential: true);
    final b = GoalIndicators.of(o, DateTime(2030, 1, 10))[1];
    expect(b.expected, 0);
    expect(b.isBehind, isFalse);
    final later = GoalIndicators.of(o, DateTime(2030, 1, 16))[1];
    expect(later.isBehind, isTrue);
  });

  test('the date is the latest of its tasks', () {
    final o = goal([
      task(1, groups: ['G'], deadline: DateTime(2030, 1, 11)),
      task(2, groups: ['G'], deadline: DateTime(2030, 1, 25)),
    ]);
    expect(GoalIndicators.of(o, DateTime(2030, 1, 1)).single.deadline,
        DateTime(2030, 1, 25));
  });

  test('forMetric finds its indicator', () {
    final a = task(1, groups: ['G']);
    final o = goal([
      a,
      task(2, groups: ['G']),
      task(3)
    ]);
    final i = GoalIndicators.forMetric(o, a, DateTime(2030, 1, 1))!;
    expect(i.title, 'G');
    expect(i.tasks.length, 2);
  });

  test('a block is named by its task, keeping the rep count', () {
    final m = task(1, milestones: [
      const Milestone(at: 10, title: 'Past-exam problems, chapter 3'),
    ]);
    expect(GoalIndicators.blockTitle('3 × Counter 1', m),
        '3 × Past-exam problems, chapter 3');
    expect(GoalIndicators.blockTitle('Counter 1 · 2.5 reps', m),
        'Past-exam problems, chapter 3 · 2.5 reps');
    expect(GoalIndicators.blockTitle('Something else', m), 'Something else');
    expect(
        GoalIndicators.blockTitle('3 × Counter 2', task(2)), '3 × Counter 2');
    expect(GoalIndicators.blockTitle('3 × Counter 1', null), '3 × Counter 1');
  });
}
