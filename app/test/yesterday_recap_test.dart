import 'package:ai_calendar/models/models.dart';
import 'package:ai_calendar/services/yesterday_recap.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final today = DateTime(2030, 1, 8, 9);
  final yesterday = DateTime(2030, 1, 7);

  DayBlock block(int metricId, double reps, {bool done = true}) => DayBlock(
        start: const TimeOfDay(hour: 9, minute: 0),
        end: const TimeOfDay(hour: 10, minute: 0),
        action: ActionType.fromString('study'),
        priority: 1,
        origin: 'indicator',
        isDone: done,
        metricId: metricId,
        reps: reps,
      );

  final lessons = Objective(
    id: 1,
    name: 'Learn German',
    unit: 'lessons',
    goal: 200,
    deadline: DateTime(2030, 12, 31),
    metrics: [
      Metric(
        id: 1,
        ObjectiveId: 1,
        name: 'Lessons',
        unit: 'lessons',
        actionDescription: 'Lesson',
        target: 200,
        current: 50,
        startDate: DateTime(2030, 1, 1),
        deadline: DateTime(2030, 12, 31),
        timePerAction: 30,
      ),
    ],
  );

  Objective weight(List<(DateTime, double)> entries) => Objective(
        id: 2,
        name: 'Lose weight',
        unit: 'kg',
        goal: 75,
        deadline: DateTime(2030, 6, 1),
        history: [
          for (final (d, v) in entries)
            ObjectiveEntry(ObjectiveId: 2, date: d, value: v),
        ],
      );

  DayPlan plan(List<DayBlock> blocks) => DayPlan(
        targetDate: yesterday,
        activationLevel: ActivationLevel.normal,
        contextSwitches: 0,
        aiReasoning: '',
        warnings: const [],
        blocks: blocks,
      );

  test('done reps yesterday: how much closer to the target', () {
    final items = YesterdayRecap.build(
      yesterdayPlan: plan([block(1, 6), block(1, 4), block(1, 5, done: false)]),
      objectives: [lessons],
      today: today,
    );
    expect(items, hasLength(1));
    expect(items.single.done, 10);
    expect(items.single.closerPct, closeTo(5, 1e-9));
  });

  test('the goal moves by the average of its indicators, shown once', () {
    Metric metric(int id, double target, double current) => Metric(
          id: id,
          ObjectiveId: 3,
          name: 'Indicator $id',
          unit: 'reps',
          actionDescription: 'Rep',
          target: target,
          current: current,
          startDate: DateTime(2030, 1, 1),
          deadline: DateTime(2030, 12, 31),
          timePerAction: 30,
        );
    final goal = Objective(
      id: 3,
      name: 'Run a marathon',
      unit: 'km',
      goal: 42,
      deadline: DateTime(2030, 12, 31),
      metrics: [metric(1, 100, 30), metric(2, 100, 50), metric(3, 100, 10)],
    );
    final items = YesterdayRecap.build(
      yesterdayPlan: plan([block(1, 20), block(2, 10)]),
      objectives: [goal],
      today: today,
    );
    expect(items, hasLength(2));
    expect(items[0].closerPct, closeTo(20, 1e-9));
    expect(items[0].goalName, isNull);
    expect(items[1].closerPct, closeTo(10, 1e-9));
    expect(items[1].goalName, 'Run a marathon');
    expect(items[1].goalBeforePct, closeTo(20, 1e-9));
    expect(items[1].goalNowPct, closeTo(30, 1e-9));
    expect(items[1].goalNowPct, closeTo(goal.progressPct * 100, 1e-9));
  });

  test('a value logged yesterday that moved toward the goal', () {
    final items = YesterdayRecap.build(
      yesterdayPlan: null,
      objectives: [
        weight([
          (DateTime(2030, 1, 1), 80),
          (yesterday.add(const Duration(hours: 8)), 79)
        ]),
      ],
      today: today,
    );
    expect(items.single.before, 80);
    expect(items.single.now, 79);
    expect(items.single.closerPct, closeTo(20, 1e-9));
  });

  test('nothing when yesterday moved nothing forward', () {
    expect(
      YesterdayRecap.build(
        yesterdayPlan: plan([block(1, 3, done: false)]),
        objectives: [
          lessons,
          weight([(DateTime(2030, 1, 1), 80), (yesterday, 81)]),
        ],
        today: today,
      ),
      isEmpty,
    );
  });
}
