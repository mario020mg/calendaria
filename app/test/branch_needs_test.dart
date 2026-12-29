// Branches of a goal can wait for others (Metric.needs): a task opens as
// soon as the branches it waits for are done, and branches that wait for
// nothing run side by side (the kitchen and the bathroom of a house works
// goal), instead of one line of steps.
import 'package:ai_calendar/models/models.dart';
import 'package:ai_calendar/services/ai_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // A task of [branch] (its top join), waiting for [needs].
  Metric task(int id, String branch,
          {List<String> needs = const [],
          double current = 0,
          double target = 1,
          double minutes = 60,
          DateTime? deadline}) =>
      Metric(
        id: id,
        ObjectiveId: 1,
        name: 'Task $id',
        unit: 'job',
        actionDescription: '',
        target: target,
        current: current,
        startDate: DateTime(2030, 1, 1),
        deadline: deadline ?? DateTime(2030, 12, 31),
        timePerAction: minutes,
        groups: [branch],
        needs: needs,
      );

  Objective works(List<Metric> metrics, {bool sequential = true}) => Objective(
        id: 1,
        name: 'House works',
        unit: 'jobs',
        goal: 6,
        deadline: DateTime(2030, 12, 31),
        metrics: metrics,
        sequential: sequential,
      );

  // Hole and insulation first; walls after insulation; wiring after
  // walls; kitchen after hole, wiring and walls; bathroom after wiring and
  // walls.
  List<Metric> house({Set<int> done = const {}}) => [
        for (final (i, b, n) in [
          (1, 'Extractor hole', <String>[]),
          (2, 'Roof insulation', <String>[]),
          (3, 'Walls', ['Roof insulation']),
          (4, 'Wiring', ['Walls']),
          (5, 'Kitchen', ['Extractor hole', 'Wiring', 'Walls']),
          (6, 'Bathroom', ['Wiring', 'walls']),
        ])
          task(i, b, needs: n, current: done.contains(i) ? 1 : 0),
      ];

  List<int> open(Objective o) => [
        for (final m in o.metricsToWorkOn)
          if (!m.isDone) m.id!
      ];

  test('branches open as soon as what they wait for is done', () {
    expect(open(works(house())), [1, 2]);
    expect(open(works(house(done: {2}))), [1, 3]);
    expect(open(works(house(done: {2, 3}))), [1, 4]);
    // The bathroom doesn't wait for the hole or the kitchen.
    expect(open(works(house(done: {2, 3, 4}))), [1, 6]);
    expect(open(works(house(done: {1, 2, 3, 4}))), [5, 6]);
  });

  test('a locked task says what it waits for', () {
    final o = works(house(done: {2}));
    final kitchen = o.metrics[4];
    expect(o.isLocked(kitchen), isTrue);
    expect(o.waitingFor(kitchen), ['Extractor hole', 'Wiring', 'Walls']);
    expect(o.currentStep, isNull);
    expect(o.isLocked(o.metrics[0]), isFalse);
  });

  test('a branch\'s pace starts when what it waits for is due', () {
    final o = works([
      task(1, 'Walls', deadline: DateTime(2030, 3, 1)),
      task(2, 'Walls', deadline: DateTime(2030, 4, 1)),
      task(3, 'Kitchen', needs: ['Walls']),
    ]);
    expect(o.paceStartOf(o.metrics[2]), DateTime(2030, 4, 1));
    expect(o.paceStartOf(o.metrics[0]), DateTime(2030, 1, 1));
  });

  test('links in a circle or to no branch are ignored', () {
    final circle = works([
      task(1, 'A', needs: ['B']),
      task(2, 'B', needs: ['A']),
      task(3, 'C'),
    ], sequential: false);
    expect(circle.usesNeeds, isFalse);
    expect(open(circle), [1, 2, 3]);

    final unknown = works([
      task(1, 'A', needs: ['Nothing like it']),
      task(2, 'B'),
    ], sequential: true);
    // No usable link: the old one line of steps.
    expect(unknown.usesNeeds, isFalse);
    expect(open(unknown), [1]);
  });

  test('goals without links keep working as before', () {
    final line = works([task(1, 'A'), task(2, 'B')]);
    expect(line.usesNeeds, isFalse);
    expect(open(line), [1]);
    final free = works([task(1, 'A'), task(2, 'B')], sequential: false);
    expect(open(free), [1, 2]);
  });

  test('needs survive saving', () {
    final m = task(1, 'Kitchen', needs: ['Walls', 'Wiring']);
    expect(Metric.fromMap(m.toMap()).needs, ['Walls', 'Wiring']);
    expect(Metric.fromMap(task(2, 'A').toMap()).needs, isEmpty);
  });

  test('the AI\'s links are cleaned', () {
    final parts = ['Hole', 'Insulation', 'Walls', 'Kitchen'];
    expect(
        AiService.needsFrom({
          'walls': ['Insulation', 'Walls', 'Not a part'],
          'Kitchen': 'Walls',
          'Nope': ['Hole'],
        }, parts),
        {
          'Walls': ['Insulation'],
          'Kitchen': ['Walls'],
        });
    expect(
        AiService.needsFrom({
          'Hole': ['Walls'],
          'Walls': ['Hole'],
        }, parts),
        isEmpty);
    expect(AiService.needsFrom('nonsense', parts), isEmpty);
  });

  test('a branch is due before what waits for it', () {
    final today = DateTime(2030, 1, 1);
    final end = DateTime(2030, 12, 31);
    // 100 h insulation, then 100 h walls; a 2 h hole only the kitchen
    // (100 h) waits for; a 50 h bathroom after the walls.
    final dated = AiService.needsDeadlines(today, end, [
      task(1, 'Hole', minutes: 120),
      task(2, 'Insulation', minutes: 6000),
      task(3, 'Walls', minutes: 6000, needs: ['Insulation']),
      task(4, 'Kitchen', minutes: 6000, needs: ['Hole', 'Walls']),
      task(5, 'Bathroom', minutes: 3000, needs: ['Walls']),
    ]);
    final due = {for (final m in dated) m.branch: m.deadline};
    // Nothing waits for these: due at the end.
    expect(due['Kitchen'], end);
    expect(due['Bathroom'], end);
    // The chain insulation → walls → kitchen fills the year in thirds.
    expect(due['Walls']!.difference(DateTime(2030, 9, 1)).inDays.abs(),
        lessThan(3));
    expect(due['Insulation']!.difference(DateTime(2030, 5, 2)).inDays.abs(),
        lessThan(3));
    // The hole only has to be ready when the kitchen starts.
    expect(due['Hole'], due['Walls']);
  });
}
