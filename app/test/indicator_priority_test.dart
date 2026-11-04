// Priority indicators (Metric.isPriority): the plan tries to finish them
// before the other indicators of their goal. Other goals are not affected.
import 'package:ai_calendar/models/models.dart';
import 'package:ai_calendar/services/ai_service.dart';
import 'package:ai_calendar/services/calendar_engine/ai_context_builder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final date = DateTime(2030, 1, 7);
  const cfg = UserConfig();
  final deadline = DateTime(2030, 12, 31);
  final soon = DateTime(2030, 1, 8); // due tomorrow: everything is due today

  Metric ind(
    int id,
    int goalId, {
    bool priority = false,
    double target = 1000,
    double minutes = 30,
    double? maxPerDay,
    String? from,
    String? to,
    DateTime? due,
  }) =>
      Metric(
        id: id,
        ObjectiveId: goalId,
        name: 'Indicator $id',
        unit: 'reps',
        actionDescription: 'Indicator $id',
        target: target,
        startDate: date,
        deadline: due ?? deadline,
        timePerAction: minutes,
        maxRepsPerDay: maxPerDay,
        timeFrom: from,
        timeTo: to,
        isPriority: priority,
      );

  Objective goal(int id, List<Metric> metrics) => Objective(
        id: id,
        name: 'Goal $id',
        unit: 'reps',
        goal: 1000,
        deadline: deadline,
        metrics: metrics,
      );

  DayPlan plan(List<Objective> objectives) => AiService.buildLocalPlan(
        ctx: AiContextBuilder.buildContext(
          date: date,
          activation: ActivationLevel.normal,
          cfg: cfg,
          events: const [],
          objectives: objectives,
          now: DateTime(2030, 1, 6, 12),
        ),
        cfg: cfg,
      );

  int minute(TimeOfDay t) => t.hour * 60 + t.minute;
  List<DayBlock> blocksOf(DayPlan p, int id) =>
      p.blocks.where((b) => b.metricId == id).toList();
  double repsOf(DayPlan p, int id) =>
      blocksOf(p, id).fold(0.0, (s, b) => s + (b.reps ?? 0));
  int minutesOf(DayPlan p, int id) =>
      blocksOf(p, id).fold(0, (s, b) => s + b.durationMinutes);
  int firstStart(DayPlan p, int id) => blocksOf(p, id)
      .map((b) => minute(b.start))
      .reduce((a, b) => a < b ? a : b);

  test('it goes before the others of its goal, even when listed last', () {
    final p = plan([
      goal(1, [
        ind(1, 1, maxPerDay: 3),
        ind(2, 1, maxPerDay: 3),
        ind(3, 1, priority: true, maxPerDay: 3),
      ]),
    ]);
    expect(firstStart(p, 3), lessThan(firstStart(p, 1)));
    expect(firstStart(p, 3), lessThan(firstStart(p, 2)));
  });

  test('it does not go before another goal', () {
    final p = plan([
      goal(1, [ind(1, 1, maxPerDay: 3)]),
      goal(2, [
        ind(2, 2, maxPerDay: 3),
        ind(3, 2, priority: true, maxPerDay: 3),
      ]),
    ]);
    expect(firstStart(p, 1), lessThan(firstStart(p, 3)));
    // The goal stays together, priority first.
    expect(firstStart(p, 3), lessThan(firstStart(p, 2)));
  });

  test('other goals keep their time: only the split inside the goal changes',
      () {
    List<Objective> goals(bool priority) => [
          goal(1, [ind(1, 1)]),
          goal(2, [ind(2, 2), ind(3, 2, priority: priority)]),
        ];
    final without = plan(goals(false));
    final withIt = plan(goals(true));
    expect(minutesOf(withIt, 1), closeTo(minutesOf(without, 1), 60));
    expect(repsOf(withIt, 3), greaterThan(repsOf(without, 3)));
    expect(repsOf(withIt, 2), lessThan(repsOf(without, 2)));
    expect(minutesOf(withIt, 2) + minutesOf(withIt, 3),
        closeTo(minutesOf(without, 2) + minutesOf(without, 3), 60));
  });

  test('its goal mates are not prohibited: they keep their pace', () {
    final p = plan([
      goal(1, [ind(1, 1), ind(2, 1, priority: true)]),
    ]);
    expect(repsOf(p, 1), greaterThanOrEqualTo(3)); // 1000 reps in 358 days
    expect(repsOf(p, 2), greaterThan(repsOf(p, 1)));
    expect(p.breakdown?.unplaced ?? const [], isEmpty);
  });

  test('what it cannot use goes to its goal mates', () {
    final limit = plan([
      goal(1, [ind(1, 1), ind(2, 1, priority: true, maxPerDay: 4)]),
    ]);
    expect(repsOf(limit, 2), 4);
    expect(repsOf(limit, 1), greaterThan(5));

    final finishing = plan([
      goal(1, [ind(1, 1), ind(2, 1, priority: true, target: 3)]),
    ]);
    expect(repsOf(finishing, 2), 3);
    expect(repsOf(finishing, 1), greaterThan(5));
  });

  test('a full day keeps its reps over those of its goal mates', () {
    final p = plan([
      goal(1, [
        ind(1, 1, target: 60, minutes: 60, due: soon),
        ind(2, 1, priority: true, target: 8, minutes: 60, due: soon),
      ]),
    ]);
    expect(repsOf(p, 2), 8);
    expect(p.breakdown!.unplaced.map((u) => u.metricId), [1]);
  });

  test('a goal mate with hours keeps them when the day has room', () {
    final p = plan([
      goal(1, [
        ind(1, 1, maxPerDay: 1, to: '14:00', minutes: 15),
        ind(2, 1, priority: true, target: 7, minutes: 60, due: soon),
      ]),
    ]);
    expect(repsOf(p, 1), 1);
    expect(minute(blocksOf(p, 1).single.end), lessThanOrEqualTo(14 * 60));
    expect(repsOf(p, 2), 7);
    expect(p.breakdown?.unplaced ?? const [], isEmpty);
  });

  test('on a full day it beats a goal mate limited to some hours', () {
    final usable = minute(cfg.usableEnd) - minute(cfg.usableStart);
    final p = plan([
      goal(1, [
        ind(1, 1, to: '14:00', target: 100, minutes: 60, due: soon),
        ind(2, 1, priority: true, target: 200, minutes: 60, due: soon),
      ]),
    ]);
    expect(minutesOf(p, 2), greaterThan(usable * 0.6));
    expect(minutesOf(p, 1), lessThan(minutesOf(p, 2)));
  });

  test('it keeps its own hours', () {
    final p = plan([
      goal(1, [ind(1, 1), ind(2, 1, priority: true, from: '20:00')]),
    ]);
    for (final b in blocksOf(p, 2)) {
      expect(minute(b.start), greaterThanOrEqualTo(20 * 60));
    }
    expect(repsOf(p, 1), greaterThan(0));
  });

  test('blocks never overlap', () {
    final p = plan([
      goal(1, [ind(1, 1), ind(2, 1, priority: true)]),
      goal(2, [ind(3, 2, to: '14:00', maxPerDay: 1, minutes: 15), ind(4, 2)]),
    ]);
    final sorted = [...p.blocks]
      ..sort((a, b) => minute(a.start) - minute(b.start));
    for (var i = 1; i < sorted.length; i++) {
      expect(minute(sorted[i].start),
          greaterThanOrEqualTo(minute(sorted[i - 1].end)));
    }
  });

  test('saved and read back; rows from before default to not priority', () {
    final m = ind(1, 1, priority: true);
    expect(Metric.fromMap({...m.toMap(), 'current': 0}).isPriority, isTrue);
    final old = {...m.toMap(), 'current': 0}..remove('is_priority');
    expect(Metric.fromMap(old).isPriority, isFalse);
  });
}
