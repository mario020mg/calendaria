import 'package:ai_calendar/models/models.dart';
import 'package:ai_calendar/services/ai_service.dart';
import 'package:ai_calendar/services/calendar_engine/ai_context_builder.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final day = DateTime(2030, 1, 7);

  Metric puzzles(
          {double b = 0.3,
          double current = 0,
          double? practice,
          DateTime? lastPracticed}) =>
      Metric(
        id: 1,
        ObjectiveId: 1,
        name: 'Puzzles',
        unit: 'puzzles',
        actionDescription: 'Solve a puzzle',
        target: 5000,
        current: current,
        startDate: DateTime(2030, 1, 1),
        deadline: DateTime(2030, 12, 31),
        timePerAction: 10,
        learningRate: b,
        practice: practice,
        lastPracticed: lastPracticed,
      );

  test('reps get quicker, approaching half the first one', () {
    final m = puzzles();
    expect(m.repMinutes(1), 10);
    // 10 × (0.5 + 0.5 × 8^-0.3)
    expect(m.repMinutes(8), closeTo(10 * (0.5 + 0.5 * 0.5359), 1e-3));
    expect(m.repMinutes(1000), greaterThan(5));
    expect(m.repMinutes(1000), lessThan(5.7));
  });

  test('total time follows the curve; no learning = reps × minutes', () {
    expect(puzzles(b: 0).minutesForReps(0, 200), 2000);
    final m = puzzles();
    final curved = m.minutesForReps(0, 200);
    var sum = 0.0;
    for (var n = 1; n <= 200; n++) {
      sum += m.repMinutes(n.toDouble());
    }
    expect(curved, closeTo(sum, sum * 0.02));
    expect(curved, lessThan(1400)); // not 2,000
  });

  group('practice level', () {
    test('practising yesterday costs nothing', () {
      final m = puzzles(practice: 100, lastPracticed: DateTime(2030, 1, 6));
      expect(m.levelOn(day), 100);
    });

    test('each day off takes 5% away', () {
      final m = puzzles(practice: 100, lastPracticed: DateTime(2030, 1, 3));
      // Practised on the 3rd: the 4th, 5th and 6th were days off.
      expect(m.levelOn(day), closeTo(100 * 0.95 * 0.95 * 0.95, 1e-9));
    });

    test('reps count after the fade, and today becomes the last day', () {
      final m = puzzles(practice: 100, lastPracticed: DateTime(2030, 1, 3))
          .practised(10, day);
      expect(m.practice, closeTo(85.7375 + 10, 1e-9));
      expect(m.lastPracticed, day);
      expect(m.levelOn(DateTime(2030, 1, 8)), m.practice);
    });

    test('undoing reps never fakes a practice day', () {
      final m = puzzles(practice: 50, lastPracticed: DateTime(2030, 1, 6))
          .practised(-5, day);
      expect(m.practice, 45);
      expect(m.lastPracticed, DateTime(2030, 1, 6));
    });

    test('without tracking yet, the level is the reps done', () {
      expect(puzzles(current: 40).levelOn(day), 40);
    });
  });

  int repsInPlan(Metric m) {
    final plan = AiService.buildLocalPlan(
      ctx: AiContextBuilder.buildContext(
        date: day,
        activation: ActivationLevel.normal,
        cfg: const UserConfig(),
        events: const [],
        objectives: [
          Objective(
            id: 1,
            name: 'Chess',
            unit: 'rating',
            goal: 1800,
            deadline: DateTime(2030, 12, 31),
            metrics: [m],
          ),
        ],
        now: DateTime(2030, 1, 6, 12),
      ),
      cfg: const UserConfig(),
    );
    return plan.blocks
        .where((b) => b.metricId == 1)
        .fold(0.0, (s, b) => s + (b.reps ?? 0))
        .round();
  }

  test('steady practice fits more reps into a day', () {
    final fresh = repsInPlan(puzzles(b: 0, current: 500));
    final practised = repsInPlan(puzzles(
        current: 500, practice: 500, lastPracticed: DateTime(2030, 1, 6)));
    expect(practised, greaterThan(fresh * 1.5));
  });

  test('a month off: fewer reps fit than with steady practice', () {
    final steady = repsInPlan(puzzles(
        current: 500, practice: 500, lastPracticed: DateTime(2030, 1, 6)));
    final away = repsInPlan(puzzles(
        current: 500, practice: 500, lastPracticed: DateTime(2029, 12, 1)));
    expect(away, lessThan(steady));
  });

  test('the dose counts the faster reps', () {
    final drill = {
      'name': 'Drill',
      'target': 100,
      'minutes_per_unit': 10,
      'learning_rate': 0.3,
    };
    AiService.applyDose([drill], 100, 180); // 100 h = 6,000 min
    final m = puzzles().copyWith(target: (drill['target'] as num).toDouble());
    expect(m.minutesForReps(0, m.target), greaterThanOrEqualTo(6000 - 1));
    expect(drill['target'] as num, greaterThan(600)); // not just 6,000 / 10
  });
}
