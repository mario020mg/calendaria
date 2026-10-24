import 'package:ai_calendar/models/models.dart';
import 'package:ai_calendar/widgets/objective_review_sheet.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Metric metric(int id, double current, double target) => Metric(
        id: id,
        ObjectiveId: 1,
        name: 'M$id',
        unit: 'reps',
        actionDescription: '',
        target: target,
        current: current,
        startDate: DateTime(2030, 1, 1),
        deadline: DateTime(2030, 3, 1),
        timePerAction: 30,
        maxRepsPerDay: id == 2 ? 1 : null,
      );

  Objective objective(List<Metric> metrics, {ObjectiveOutcome? outcome}) =>
      Objective(
        id: 1,
        name: 'Speak German',
        unit: 'level',
        goal: 2,
        deadline: DateTime(2030, 3, 1),
        history: [
          ObjectiveEntry(ObjectiveId: 1, date: DateTime(2030, 1, 1), value: 0)
        ],
        metrics: metrics,
        outcome: outcome,
      );

  test('percentage follows the indicators, not the logged value', () {
    final o = objective([metric(1, 50, 100), metric(2, 10, 10)]);
    expect(o.progressPct, closeTo(0.75, 1e-9));
    expect(o.needsReview, isFalse);
  });

  test('all indicators done: asks for a review until answered', () {
    final done = [metric(1, 100, 100), metric(2, 10, 10)];
    expect(objective(done).needsReview, isTrue);
    expect(objective(done).progressPct, 1);
    final missed = objective(done, outcome: ObjectiveOutcome.missed);
    expect(missed.needsReview, isFalse);
    final back = Objective.fromMap({
      ...missed.copyWith(outcomeNote: 'no speaking practice').toMap(),
      'id': 1,
    });
    expect(back.outcome, ObjectiveOutcome.missed);
    expect(back.outcomeNote, 'no speaking practice');
  });

  test('try again: same goal from today, indicators at zero', () {
    final retry = retryObjective(
        objective([metric(1, 100, 100), metric(2, 10, 10)],
            outcome: ObjectiveOutcome.missed),
        DateTime(2030, 4, 10));
    expect(retry.id, isNull);
    expect(retry.outcome, isNull);
    expect(retry.deadline, DateTime(2030, 6, 8)); // same 59 days
    expect(retry.metrics.map((m) => m.current), [0, 0]);
    expect(retry.metrics[1].maxRepsPerDay, 1);
  });
}
