import 'package:ai_calendar/models/models.dart';
import 'package:ai_calendar/services/calendar_engine/objective_difficulty.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final today = DateTime(2030, 1, 7);

  Metric metric(int id, DateTime deadline, {double b = 0}) => Metric(
        id: id,
        ObjectiveId: 1,
        name: 'M$id',
        unit: 'reps',
        actionDescription: 'Do a rep',
        target: 3000,
        startDate: DateTime(2030, 1, 1),
        deadline: deadline,
        timePerAction: 10,
        learningRate: b,
      );

  DifficultyReport assess(List<Metric> metrics) => ObjectiveDifficulty.assess(
        objectives: [
          Objective(
            id: 1,
            name: 'Goal',
            unit: 'rating',
            goal: 1,
            deadline: DateTime(2030, 12, 31),
            metrics: metrics,
          ),
        ],
        cfg: const UserConfig(),
        templates: const [],
        events: const [],
        today: today,
      )!;

  test('needed / free a day matches the load, with faster reps', () {
    // The practice curve makes the whole target cheaper than today's reps.
    final r = assess([metric(1, DateTime(2030, 3, 1), b: 0.3)]);
    expect(r.neededMinutesPerDay / r.freeMinutesPerDay,
        closeTo(r.load, 0.01));
  });

  test('needed / free a day matches the load at the tightest deadline', () {
    final r = assess([
      metric(1, DateTime(2030, 2, 1)),
      metric(2, DateTime(2030, 12, 1)),
    ]);
    expect(r.tightestDeadline, DateTime(2030, 2, 1));
    expect(r.neededMinutesPerDay / r.freeMinutesPerDay,
        closeTo(r.load, 0.01));
  });
}
