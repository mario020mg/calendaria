import 'package:ai_calendar/models/models.dart';
import 'package:ai_calendar/services/ai_service.dart';
import 'package:ai_calendar/services/calendar_engine/ai_context_builder.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final date = DateTime(2030, 1, 7);
  const cfg = UserConfig();

  Objective language({double? maxPerDay, int id = 1, String name = 'Lesson'}) =>
      Objective(
        id: id,
        name: 'Learn $name',
        unit: 'lessons',
        goal: 200,
        deadline: DateTime(2030, 12, 31),
        metrics: [
          Metric(
            id: id,
            ObjectiveId: id,
            name: name,
            unit: 'lessons',
            actionDescription: name,
            target: 200,
            startDate: date,
            deadline: DateTime(2030, 12, 31),
            timePerAction: 30,
            maxRepsPerDay: maxPerDay,
          ),
        ],
      );

  double repsOf(DayPlan plan, int metricId) => plan.blocks
      .where((b) => b.metricId == metricId)
      .fold(0.0, (s, b) => s + (b.reps ?? 0));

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

  test('no daily limit: free time fills with lessons', () {
    final p = plan([language()]);
    expect(repsOf(p, 1), greaterThan(5));
    expect(p.breakdown?.unplaced ?? const [], isEmpty);
    for (final b in p.blocks) {
      expect(b.durationMinutes, lessThanOrEqualTo(300));
    }
  });

  test('once a day: still one lesson', () {
    expect(repsOf(plan([language(maxPerDay: 1)]), 1), 1);
  });

  test('two goals share the free time', () {
    final p = plan([language(), language(id: 2, name: 'Chess')]);
    expect(repsOf(p, 1), greaterThan(2));
    expect(repsOf(p, 2), greaterThan(2));
    expect(p.breakdown?.unplaced ?? const [], isEmpty);
  });
}
