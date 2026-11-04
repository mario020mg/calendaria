// Indicators limited to some hours (Metric.timeFrom/timeTo): the plan never
// places them anywhere else.
import 'package:ai_calendar/models/models.dart';
import 'package:ai_calendar/services/ai_service.dart';
import 'package:ai_calendar/services/calendar_engine/ai_context_builder.dart';
import 'package:ai_calendar/services/calendar_engine/time_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final date = DateTime(2030, 1, 7);
  const cfg = UserConfig();

  Objective goal(
    int id,
    String name, {
    String? from,
    String? to,
    double minutes = 30,
    double? maxPerDay,
    double target = 200,
  }) =>
      Objective(
        id: id,
        name: name,
        unit: 'reps',
        goal: target,
        deadline: DateTime(2030, 12, 31),
        metrics: [
          Metric(
            id: id,
            ObjectiveId: id,
            name: name,
            unit: 'reps',
            actionDescription: name,
            target: target,
            startDate: date,
            deadline: DateTime(2030, 12, 31),
            timePerAction: minutes,
            maxRepsPerDay: maxPerDay,
            timeFrom: from,
            timeTo: to,
          ),
        ],
      );

  Map<String, dynamic> ctxOf(List<Objective> objectives, {DateTime? now}) =>
      AiContextBuilder.buildContext(
        date: date,
        activation: ActivationLevel.normal,
        cfg: cfg,
        events: const [],
        objectives: objectives,
        now: now ?? DateTime(2030, 1, 6, 12),
      );

  DayPlan plan(List<Objective> objectives, {DateTime? now}) =>
      AiService.buildLocalPlan(ctx: ctxOf(objectives, now: now), cfg: cfg);

  int minute(TimeOfDay t) => t.hour * 60 + t.minute;

  List<DayBlock> blocksOf(DayPlan p, int id) =>
      p.blocks.where((b) => b.metricId == id).toList();

  void expectInside(DayPlan p, int id, {int? from, int? to}) {
    final blocks = blocksOf(p, id);
    expect(blocks, isNotEmpty, reason: 'metric $id was not placed');
    for (final b in blocks) {
      if (from != null) expect(minute(b.start), greaterThanOrEqualTo(from));
      if (to != null) expect(minute(b.end), lessThanOrEqualTo(to));
    }
  }

  final fourteen = TimeUtils.slotAfternoonStart.totalMinutes;
  final twenty = TimeUtils.slotEveningStart.totalMinutes;

  test('morning stays in the morning, also filling free time', () {
    final p = plan([goal(1, 'Lesson', to: '14:00')]);
    expectInside(p, 1, to: fourteen);
    expect(p.breakdown?.unplaced ?? const [], isEmpty);
  });

  test('evening stays in the evening', () {
    final p = plan([goal(1, 'Lesson', from: '20:00', maxPerDay: 1)]);
    expectInside(p, 1, from: twenty);
  });

  test('custom hours are respected', () {
    final p = plan([goal(1, 'Call', from: '10:00', to: '11:00', maxPerDay: 1)]);
    expectInside(p, 1, from: 600, to: 660);
  });

  test('a limited indicator keeps its hours next to others, which fill the day',
      () {
    final p = plan([
      goal(1, 'Chess'),
      goal(2, 'German'),
      goal(3, 'Vitamins', to: '14:00', maxPerDay: 1, minutes: 15),
      goal(4, 'Journal', from: '20:00', maxPerDay: 1, minutes: 15),
    ]);
    expectInside(p, 3, to: fourteen);
    expectInside(p, 4, from: twenty);
    expect(blocksOf(p, 1), isNotEmpty);
    expect(blocksOf(p, 2), isNotEmpty);
    expect(p.breakdown?.unplaced ?? const [], isEmpty);
    // Nothing overlaps.
    final sorted = [...p.blocks]..sort((a, b) => minute(a.start) - minute(b.start));
    for (var i = 1; i < sorted.length; i++) {
      expect(minute(sorted[i].start),
          greaterThanOrEqualTo(minute(sorted[i - 1].end)));
    }
  });

  test('an urgent indicator does not take the only hours of a limited one', () {
    final p = plan([
      goal(1, 'Urgent', target: 20, maxPerDay: 20, minutes: 60),
      goal(2, 'Pill', from: '09:00', to: '09:30', maxPerDay: 1),
    ]);
    expectInside(p, 2, from: 540, to: 570);
    expect(blocksOf(p, 1), isNotEmpty);
  });

  test('past its hours today: under what did not fit, never placed late', () {
    final p = plan([goal(1, 'Morning walk', to: '14:00', maxPerDay: 1)],
        now: DateTime(2030, 1, 7, 18));
    expect(blocksOf(p, 1), isEmpty);
    expect(p.breakdown!.unplaced.single.metricId, 1);
  });

  test('a day with usable hours ending before evening leaves it unplaced', () {
    const short = UserConfig(usableEnd: TimeOfDay(hour: 19, minute: 0));
    final p = AiService.buildLocalPlan(
      ctx: AiContextBuilder.buildContext(
        date: date,
        activation: ActivationLevel.normal,
        cfg: short,
        events: const [],
        objectives: [goal(1, 'Journal', from: '20:00', maxPerDay: 1)],
        now: DateTime(2030, 1, 6, 12),
      ),
      cfg: short,
    );
    expect(blocksOf(p, 1), isEmpty);
    expect(p.breakdown!.unplaced.single.metricId, 1);
    TimeUtils.useConfig(cfg);
  });

  test('without hours nothing changes: free time is still filled', () {
    final p = plan([goal(1, 'Lesson')]);
    final morningOnly = plan([goal(1, 'Lesson', to: '14:00')]);
    double reps(DayPlan x) => blocksOf(x, 1).fold(0.0, (s, b) => s + b.reps!);
    expect(reps(p), greaterThan(reps(morningOnly)));
    expect(blocksOf(p, 1).last.end.hour, greaterThanOrEqualTo(14));
  });

  test('the free time a limited indicator cannot use goes to the others', () {
    final p = plan([
      goal(1, 'Morning', from: '09:00', to: '10:00'),
      goal(2, 'Rest of day'),
    ]);
    expectInside(p, 1, from: 540, to: 600);
    final day = minute(cfg.usableEnd) - minute(cfg.usableStart);
    final other =
        blocksOf(p, 2).fold(0, (s, b) => s + b.durationMinutes);
    expect(other, greaterThan(day / 2));
  });

  test('hours survive saving', () {
    final m = goal(1, 'x', from: '08:00', to: '09:30').metrics.single;
    final back = Metric.fromMap({...m.toMap(), 'current': 0});
    expect(back.timeFrom, '08:00');
    expect(back.timeTo, '09:30');
  });
}
