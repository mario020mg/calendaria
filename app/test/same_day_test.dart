// "Same day every day" (UserConfig.sameDayEveryDay): new plans repeat the
// last similar day.
import 'package:ai_calendar/models/models.dart';
import 'package:ai_calendar/services/ai_service.dart';
import 'package:ai_calendar/services/calendar_engine/ai_context_builder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final day1 = DateTime(2030, 1, 7);
  final day2 = DateTime(2030, 1, 8);
  const cfg = UserConfig();
  final deadline = DateTime(2030, 12, 31);

  Metric ind(
    int id,
    int goalId, {
    double target = 1000,
    double current = 0,
    double minutes = 30,
    double? maxPerDay = 2,
    String? to,
  }) =>
      Metric(
        id: id,
        ObjectiveId: goalId,
        name: 'Indicator $id',
        unit: 'reps',
        actionDescription: 'Indicator $id',
        target: target,
        current: current,
        startDate: day1,
        deadline: deadline,
        timePerAction: minutes,
        maxRepsPerDay: maxPerDay,
        timeTo: to,
      );

  Objective goal(int id, List<Metric> metrics, {bool sequential = false}) =>
      Objective(
        id: id,
        name: 'Goal $id',
        unit: 'reps',
        goal: 1000,
        deadline: deadline,
        sequential: sequential,
        metrics: metrics,
      );

  DayPlan plan(
    DateTime date,
    List<Objective> objectives, {
    DayPlan? sameDayAs,
    List<AnnualEvent> events = const [],
    WeekTemplate? template,
    DateTime? now,
  }) =>
      AiService.buildLocalPlan(
        ctx: AiContextBuilder.buildContext(
          date: date,
          activation: ActivationLevel.normal,
          cfg: cfg,
          events: events,
          objectives: objectives,
          template: template,
          sameDayAs: sameDayAs,
          now: now ?? DateTime(2030, 1, 6, 12),
        ),
        cfg: cfg,
      );

  String time(TimeOfDay t) =>
      '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';
  List<String> shape(DayPlan p) => [
        for (final b in p.blocks)
          if (b.metricId != null)
            '${b.metricId} ${time(b.start)}-${time(b.end)} ${b.reps}',
      ]..sort();
  DayBlock blockOf(DayPlan p, int id) =>
      p.blocks.firstWhere((b) => b.metricId == id);
  double repsOf(DayPlan p, int id) => p.blocks
      .where((b) => b.metricId == id)
      .fold(0.0, (s, b) => s + (b.reps ?? 0));

  /// A copy of [p] with [id]'s blocks moved to start at [hour].
  DayPlan moved(DayPlan p, int id, int hour) => p.copyWith(blocks: [
        for (final b in p.blocks)
          if (b.metricId == id)
            DayBlock(
              start: TimeOfDay(hour: hour, minute: 0),
              end: TimeOfDay(
                  hour: hour + b.durationMinutes ~/ 60,
                  minute: b.durationMinutes % 60),
              action: b.action,
              description: b.description,
              priority: b.priority,
              origin: b.origin,
              metricId: b.metricId,
              reps: b.reps,
            )
          else
            b,
      ]);

  final twoGoals = [
    goal(1, [ind(1, 1)]),
    goal(2, [ind(2, 2)]),
  ];

  test('the next day comes out the same, block for block', () {
    final first = plan(day1, twoGoals);
    expect(plan(day2, twoGoals, sameDayAs: first).blocks, isNotEmpty);
    expect(shape(plan(day2, twoGoals, sameDayAs: first)), shape(first));
  });

  test('with free time filled too', () {
    final goals = [
      goal(1, [ind(1, 1, maxPerDay: null)]),
      goal(2, [ind(2, 2, maxPerDay: null)]),
    ];
    final first = plan(day1, goals);
    expect(shape(plan(day2, goals, sameDayAs: first)), shape(first));
  });

  test('times you moved are what gets repeated', () {
    final first = moved(plan(day1, twoGoals), 2, 18);
    final next = plan(day2, twoGoals, sameDayAs: first);
    expect(blockOf(next, 2).start, const TimeOfDay(hour: 18, minute: 0));
    expect(blockOf(next, 1).start, blockOf(first, 1).start);
  });

  test('without it, the usual rules decide', () {
    final first = moved(plan(day1, twoGoals), 2, 18);
    expect(blockOf(plan(day2, twoGoals), 2).start,
        isNot(const TimeOfDay(hour: 18, minute: 0)));
    expect(blockOf(first, 2).start, const TimeOfDay(hour: 18, minute: 0));
  });

  test('a finished step hands its time to the next one', () {
    final before = goal(1, [ind(1, 1), ind(2, 1)], sequential: true);
    final first = moved(plan(day1, [before]), 1, 18);
    final after = goal(
        1, [ind(1, 1, current: 1000), ind(2, 1)],
        sequential: true);
    final next = plan(day2, [after], sameDayAs: first);
    expect(repsOf(next, 1), 0);
    expect(blockOf(next, 2).start, const TimeOfDay(hour: 18, minute: 0));
  });

  test('a finished indicator hands its time to another of its goal', () {
    // Indicator 2 now needs more than its own slot holds (1 rep yesterday).
    final before = goal(1, [ind(1, 1), ind(2, 1, maxPerDay: 1)]);
    final first = moved(moved(plan(day1, [before]), 1, 18), 2, 9);
    final after = goal(1, [ind(1, 1, current: 1000), ind(2, 1, maxPerDay: 4)]);
    final next = plan(day2, [after], sameDayAs: first);
    expect(next.blocks.where((b) => b.metricId == 1), isEmpty);
    expect(next.blocks.where((b) => b.metricId == 2).map((b) => b.start),
        contains(const TimeOfDay(hour: 18, minute: 0)));
  });

  test('a finished indicator never gives its time to another goal', () {
    final first = moved(plan(day1, twoGoals), 1, 18);
    final next = plan(
        day2,
        [
          goal(1, [ind(1, 1, current: 1000)]),
          goal(2, [ind(2, 2)]),
        ],
        sameDayAs: first);
    expect(next.blocks.any((b) => b.metricId == 2 && b.start.hour == 18),
        isFalse);
    expect(repsOf(next, 2), greaterThan(0));
  });

  test('a new indicator goes around the repeated ones', () {
    final first = plan(day1, twoGoals);
    final next = plan(
        day2,
        [
          ...twoGoals,
          goal(3, [ind(3, 3)]),
        ],
        sameDayAs: first);
    expect(blockOf(next, 1).start, blockOf(first, 1).start);
    expect(blockOf(next, 2).start, blockOf(first, 2).start);
    expect(repsOf(next, 3), greaterThan(0));
  });

  test('something else at that time: the reps still get placed', () {
    final first = moved(plan(day1, twoGoals), 2, 18);
    final template = WeekTemplate(id: 1, name: 'Work', blocks: [
      TemplateBlock(
        templateId: 1,
        dayOfWeek: day2.weekday - 1,
        start: const TimeOfDay(hour: 17, minute: 0),
        end: const TimeOfDay(hour: 20, minute: 0),
        action: ActionType.work,
      ),
    ]);
    final next = plan(day2, twoGoals, sameDayAs: first, template: template);
    expect(repsOf(next, 2), 2);
    expect(next.blocks.any((b) => b.metricId == 2 && b.start.hour == 18),
        isFalse);
  });

  test('a time past the indicator\'s own hours is not repeated', () {
    final first = moved(plan(day1, twoGoals), 2, 18);
    final next = plan(
        day2,
        [
          goal(1, [ind(1, 1)]),
          goal(2, [ind(2, 2, to: '14:00')]),
        ],
        sameDayAs: first);
    expect(next.blocks.where((b) => b.metricId == 2).every((b) => b.end.hour < 15),
        isTrue);
    expect(repsOf(next, 2), 2);
  });

  test('times already past today are placed from now on', () {
    final first = plan(day1, twoGoals);
    final next = plan(day2, twoGoals,
        sameDayAs: first, now: DateTime(2030, 1, 8, 15));
    for (final b in next.blocks.where((b) => b.metricId != null)) {
      expect(b.start.hour, greaterThanOrEqualTo(15));
    }
    expect(repsOf(next, 1), 2);
  });

  test('the setting survives saving; older rows are off', () {
    final map = cfg.copyWith(sameDayEveryDay: true).toMap();
    expect(UserConfig.fromMap(map).sameDayEveryDay, isTrue);
    expect(UserConfig.fromMap({...map}..remove('same_day_every_day'))
        .sameDayEveryDay, isFalse);
  });
}
