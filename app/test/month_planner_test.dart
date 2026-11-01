import 'package:ai_calendar/models/models.dart';
import 'package:ai_calendar/services/ai_service.dart';
import 'package:ai_calendar/services/calendar_engine/ai_context_builder.dart';
import 'package:ai_calendar/services/month_planner.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const cfg = UserConfig();
  final today = DateTime(2030, 1, 10);

  Objective reading({double target = 60, double? maxPerDay = 1}) => Objective(
        id: 1,
        name: 'Read',
        unit: 'chapters',
        goal: target,
        deadline: DateTime(2030, 3, 1),
        metrics: [
          Metric(
            id: 1,
            ObjectiveId: 1,
            name: 'Chapter',
            unit: 'chapters',
            actionDescription: 'Read a chapter',
            target: target,
            startDate: DateTime(2030, 1, 1),
            deadline: DateTime(2030, 3, 1),
            timePerAction: 30,
            maxRepsPerDay: maxPerDay,
            learningRate: 0.3,
          ),
        ],
      );

  double repsOf(DayPlan plan) => plan.blocks
      .where((b) => b.metricId == 1)
      .fold(0.0, (s, b) => s + (b.reps ?? 0));

  /// What MonthPlanner.generate does per day, without the database.
  List<DayPlan> planMonth(List<Objective> objectives) {
    final plans = <DayPlan>[];
    for (final date in MonthPlanner.daysToPlan(today, today)) {
      final plan = AiService.buildLocalPlan(
        ctx: AiContextBuilder.buildContext(
          date: date,
          activation: ActivationLevel.normal,
          cfg: cfg,
          events: const [],
          objectives: objectives,
          now: DateTime(2030, 1, 10, 6),
        ),
        cfg: cfg,
      );
      plans.add(plan);
      objectives = MonthPlanner.afterPlan(objectives, plan);
    }
    return plans;
  }

  test('days to plan: today to the end of the month', () {
    final days = MonthPlanner.daysToPlan(DateTime(2030, 1), today);
    expect(days.first, DateTime(2030, 1, 10));
    expect(days.last, DateTime(2030, 1, 31));
    expect(days, hasLength(22));
    expect(MonthPlanner.daysToPlan(DateTime(2030, 2), today), hasLength(28));
    expect(MonthPlanner.daysToPlan(DateTime(2029, 12), today), isEmpty);
  });

  test('afterPlan counts undone indicator reps and practice', () {
    final o = [reading()];
    final plan = DayPlan(
      targetDate: today,
      activationLevel: ActivationLevel.normal,
      blocks: [
        const DayBlock(
          start: TimeOfDay(hour: 9, minute: 0),
          end: TimeOfDay(hour: 9, minute: 30),
          action: ActionType.learning,
          description: 'Read',
          metricId: 1,
          reps: 1,
        ),
        const DayBlock(
          start: TimeOfDay(hour: 10, minute: 0),
          end: TimeOfDay(hour: 10, minute: 30),
          action: ActionType.learning,
          description: 'Read (done, already counted)',
          metricId: 1,
          reps: 1,
          isDone: true,
        ),
      ],
    );
    final m = MonthPlanner.afterPlan(o, plan).single.metrics.single;
    expect(m.current, 1);
    expect(m.levelOn(today), 1);
    expect(m.lastPracticed, today);
  });

  test('every day gets its own reps, not the same ones again', () {
    // 60 chapters over 50 days, once a day: a chapter every day.
    final plans = planMonth([reading()]);
    expect(plans, hasLength(22));
    for (final p in plans) {
      expect(repsOf(p), 1, reason: '${p.targetDate}');
    }
  });

  test('a goal finished mid-month leaves the later days free of it', () {
    final plans = planMonth([reading(target: 5, maxPerDay: null)]);
    final total = plans.fold(0.0, (s, p) => s + repsOf(p));
    expect(total, 5);
    expect(repsOf(plans.last), 0);
  });
}
