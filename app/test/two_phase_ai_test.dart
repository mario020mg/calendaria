// Goals get their indicators in short phases: the goal is broken down, one
// call per part, until every part at the bottom can be started right now;
// then one indicator per bottom part. The indicators are asked once more
// when they count time, have reps over 2 hours or repeat names.
import 'dart:convert';

import 'package:ai_calendar/models/models.dart';
import 'package:ai_calendar/services/ai_service.dart';
import 'package:flutter_test/flutter_test.dart';

/// Answers each call by the phase its system prompt is for, and keeps what
/// it was asked. Split calls are answered by their "Part:" line (a part
/// with no answer can be started now); the others in turn.
class _ScriptedAi extends AiService {
  _ScriptedAi(
      {this.splits = const {},
      this.splitsAgain = const {},
      this.replies = const {}});
  final Map<String, Object> splits;
  // Answers when a part is asked again to split like its list mates.
  final Map<String, Object> splitsAgain;
  final Map<String, List<Object>> replies;
  final asked = <(String, String)>[];

  static String phaseOf(String system) => system.contains('"metrics": [{')
      ? 'metrics'
      : system.contains('"objectives": [{')
          ? 'objectives'
          : system.contains('{"part": ""}')
              ? 'other'
              : system.contains('{"remove": [0]}')
                  ? 'review'
                  : 'split';

  static String partOf(String prompt) =>
      RegExp(r'^Part: (.*)$', multiLine: true).firstMatch(prompt)!.group(1)!;

  @override
  Future<String> callModel(UserConfig cfg, String prompt,
      {required String systemPrompt, required int maxTokens}) async {
    final phase = phaseOf(systemPrompt);
    asked.add((phase, prompt));
    final again = prompt.contains('split this one the same way');
    final r = phase == 'split'
        ? (again ? splitsAgain[partOf(prompt)] : null) ??
            splits[partOf(prompt)] ??
            {'actionable': true, 'once': false}
        : phase == 'review' && (replies['review']?.isEmpty ?? true)
            ? {'remove': <int>[]}
            : replies[phase]!.removeAt(0);
    return r is String ? r : jsonEncode(r);
  }

  List<String> get phases => [for (final (p, _) in asked) p];
  List<String> promptsOf(String phase) => [
        for (final (p, q) in asked)
          if (p == phase) q
      ];
}

Map<String, Object> _parts(List<String> parts) =>
    {'actionable': false, 'parts': parts};

/// The goal splits into two parts that can be started now.
const _twoParts = {
  'the goal itself': {
    'actionable': false,
    'parts': ['Irregular verbs', 'Mock exams'],
  },
};

Map<String, dynamic> _metric(int branch, String name, String unit,
        {List<Map<String, Object>>? milestones}) =>
    {
      'branch': branch,
      'name': name,
      'unit': unit,
      'target': 10,
      'minutes_per_unit': 20,
      if (milestones != null) 'milestones': milestones,
    };

Map<String, Object> _answer(List<Map<String, dynamic>> metrics) => {
      'dose': 'About 50 hours for a typical person',
      'warning': '',
      'metrics': metrics,
    };

Future<List<Map<String, dynamic>>> _indicators(AiService ai) =>
    ai.generateIndicators(
      objectiveName: 'Maths quick',
      objectiveDescription: '',
      objectiveUnit: 'exam',
      objectiveGoal: 1,
      objectiveDeadline: DateTime.now().add(const Duration(days: 120)),
      cfg: const UserConfig(),
    );

void main() {
  test('the goal is split until each part can be started now', () async {
    final ai = _ScriptedAi(
      splits: {
        'the goal itself': _parts(['Repetitions', 'Knowledge of Math']),
        'Repetitions': _parts(['Find a problem bank', 'Measure time']),
        'Find a problem bank': {'actionable': true, 'once': true},
      },
      replies: {
        'metrics': [
          // The bottom parts in the tree's order: "Repetitions" down to
          // the bottom first, then "Knowledge of Math".
          _answer([
            _metric(0, 'Find a problem bank', 'bank found')..['target'] = 1,
            _metric(1, 'Timed problem set', 'problem set'),
            _metric(2, 'Learn a topic', 'topic'),
          ]),
        ],
      },
    );
    final maps = await _indicators(ai);

    // The goal, its two parts, then the two parts of "Repetitions".
    expect(ai.phases, ['split', 'split', 'split', 'split', 'split', 'metrics']);
    // A part is asked with the way down to it.
    expect(
        ai.promptsOf('split').any((p) =>
            p.contains('Way down from the goal: Repetitions > Measure time')),
        isTrue);
    // The indicators get the bottom parts; the done-once one says so.
    final metricsPrompt = ai.promptsOf('metrics').single;
    expect(metricsPrompt, contains('"area":"Knowledge of Math"'));
    expect(metricsPrompt, contains('"area":"Find a problem bank"'));
    expect(metricsPrompt, contains('"once":true'));
    expect(metricsPrompt, isNot(contains('"area":"Repetitions"')));

    // Each indicator hangs from the parts above it, nearest first.
    expect([
      for (final m in maps) m['groups']
    ], [
      ['Repetitions'],
      ['Repetitions'],
      <String>[],
    ]);
    // Its root ends in its part.
    expect([
      for (final m in maps)
        [for (final s in m['milestones'] as List<Milestone>) (s.at, s.title)]
    ], [
      [(1.0, 'Find a problem bank')],
      [(10.0, 'Measure time')],
      [(10.0, 'Knowledge of Math')],
    ]);
    expect(maps.every((m) => m['sequential'] == false), isTrue);
    expect(maps[0]['dose'], 'About 50 hours for a typical person');
  });

  test('a short one-time job is never split into clicks', () async {
    final ai = _ScriptedAi(
      splits: {
        'the goal itself': _parts(['List the six subjects', 'Study']),
        // The AI would split it, but it takes 15 minutes, once.
        'List the six subjects': {
          'minutes': 15,
          'once': true,
          'actionable': false,
          'parts': ['Open degree plan', 'Copy six names'],
        },
      },
      replies: {
        'metrics': [
          _answer([
            _metric(0, 'List the subjects', 'list made')..['target'] = 1,
            _metric(1, 'Study a topic', 'topic'),
          ]),
        ],
      },
    );
    final maps = await _indicators(ai);

    final metricsPrompt = ai.promptsOf('metrics').single;
    expect(metricsPrompt, contains('"area":"List the six subjects"'));
    expect(metricsPrompt, isNot(contains('Open degree plan')));
    expect(maps, hasLength(2));
  });

  test('a part named twice in the tree is kept once', () async {
    final ai = _ScriptedAi(
      splits: {
        'the goal itself': _parts(['Pick the subjects', 'Write the names']),
        'Pick the subjects':
            _parts(['Find the six subject names', 'Choose which six']),
        'Write the names':
            _parts(['Find the six subject names.', 'Write them in a list']),
      },
      replies: {
        'metrics': [
          _answer([for (var i = 0; i < 3; i++) _metric(i, 'Do $i', 'thing')]),
        ],
      },
    );
    await _indicators(ai);

    final metricsPrompt = ai.promptsOf('metrics').single;
    expect(
        RegExp('"area":"Find the six subject names').allMatches(metricsPrompt),
        hasLength(1));
    // "Write the names" is left with one part: it stays whole.
    expect(metricsPrompt, contains('"area":"Write the names"'));
    expect(metricsPrompt, isNot(contains('Write them in a list')));
  });

  test('a part whose split fails stays; a failed goal split throws', () async {
    final ai = _ScriptedAi(
      splits: {
        'the goal itself': _parts(['Repetitions', 'Knowledge of Math']),
        'Repetitions': 'not json',
      },
      replies: {
        'metrics': [
          _answer([
            _metric(0, 'Timed problem set', 'problem set'),
            _metric(1, 'Learn a topic', 'topic'),
          ]),
        ],
      },
    );
    final maps = await _indicators(ai);
    expect([for (final m in maps) m['groups']], [<String>[], <String>[]]);

    final broken = _ScriptedAi(splits: {'the goal itself': 'not json'});
    await expectLater(_indicators(broken), throwsA(isA<AiParseException>()));
    expect(broken.phases, ['split']);
  });

  group('redoing a part from the tree', () {
    final objective = Objective(
      id: 7,
      name: 'Maths quick',
      description: '',
      unit: 'exam',
      goal: 1,
      deadline: DateTime.now().add(const Duration(days: 60)),
    );
    final metric = Metric(
      id: 3,
      ObjectiveId: 7,
      name: 'Measure time',
      unit: 'problem set',
      actionDescription: '',
      target: 10,
      startDate: DateTime.now(),
      deadline: objective.deadline,
      timePerAction: 20,
      groups: const ['Repetitions'],
    );

    test('"Too vague" splits it and hangs the parts under it', () async {
      final ai = _ScriptedAi(
        splits: {
          // Called doable by the AI, but the user said too vague.
          'Measure time': {
            'actionable': true,
            'parts': ['Get a stopwatch app', 'Time 5 problems'],
          },
          'Get a stopwatch app': {'actionable': true, 'once': true},
        },
        replies: {
          'metrics': [
            _answer([
              _metric(0, 'Get a stopwatch app', 'app installed')
                ..['target'] = 1,
              _metric(1, 'Time 5 problems', 'problem set'),
            ]),
          ],
        },
      );
      final made = await ai.redoPart(
          objective: objective,
          metric: metric,
          title: 'Measure time',
          otherWay: false,
          cfg: const UserConfig());

      expect(ai.promptsOf('split').first, contains('too vague'));
      expect([for (final m in made) m.name],
          ['Get a stopwatch app', 'Time 5 problems']);
      expect([
        for (final m in made) m.groups
      ], [
        ['Measure time', 'Repetitions'],
        ['Measure time', 'Repetitions'],
      ]);
      expect(made.every((m) => m.ObjectiveId == 7 && m.id == null), isTrue);
    });

    test('rebuilding a goal breaks it all down again', () async {
      final ai = _ScriptedAi(splits: _twoParts, replies: {
        'metrics': [
          _answer([
            _metric(0, 'Learn 10 verbs', 'lists'),
            _metric(1, 'Mock exam', 'exams'),
          ]),
        ],
      });
      final made =
          await ai.rebuildGoal(objective: objective, cfg: const UserConfig());

      expect(ai.promptsOf('split').first, contains('Part: the goal itself'));
      expect([for (final m in made) m.name], ['Learn 10 verbs', 'Mock exam']);
      expect(made.every((m) => m.ObjectiveId == 7 && m.groups.isEmpty), isTrue);
    });

    test('"Too vague" that the AI can\'t split fails', () async {
      final ai = _ScriptedAi(splits: {
        'Measure time': {'actionable': true, 'once': false},
      });
      await expectLater(
          ai.redoPart(
              objective: objective,
              metric: metric,
              title: 'Measure time',
              otherWay: false,
              cfg: const UserConfig()),
          throwsA(isA<AiParseException>()));
    });

    test('"Not for me" takes another way, in the same place', () async {
      final ai = _ScriptedAi(
        replies: {
          'other': [
            {'part': 'Use a timed quiz app'},
          ],
          'metrics': [
            _answer([_metric(0, 'Timed quiz', 'quiz')]),
          ],
        },
      );
      final made = await ai.redoPart(
          objective: objective,
          metric: metric,
          title: 'Measure time',
          otherWay: true,
          cfg: const UserConfig());

      expect(ai.promptsOf('other').single,
          contains('Way down from the goal: Repetitions > Measure time'));
      expect(made.single.name, 'Timed quiz');
      expect(made.single.groups, ['Repetitions']);
      expect([for (final s in made.single.milestones) s.title],
          ['Use a timed quiz app']);
    });
  });

  test('a runaway breakdown stops at 32 parts', () async {
    final ai = _ScriptedAi(
      splits: {
        'the goal itself': _parts(['A', 'B', 'C', 'D']),
        // Every part splits in 4 again: 4, 16, 64 ...
        for (final p in ['A', 'B', 'C', 'D']) ...{
          p: _parts(['$p 1', '$p 2', '$p 3', '$p 4']),
          for (var i = 1; i <= 4; i++)
            '$p $i': _parts(['$p $i a', '$p $i b', '$p $i c', '$p $i d']),
        },
      },
      replies: {
        'metrics': [
          _answer([for (var i = 0; i < 32; i++) _metric(i, 'Do $i', 'thing')]),
        ],
      },
    );
    await _indicators(ai);
    final branches =
        RegExp('"area"').allMatches(ai.promptsOf('metrics').single).length;
    expect(branches, lessThanOrEqualTo(32));
    expect(branches, greaterThanOrEqualTo(4));
  });

  test('an answer counting time asks the indicators once more', () async {
    final ai = _ScriptedAi(splits: _twoParts, replies: {
      'metrics': [
        _answer([
          _metric(0, 'Study verbs', 'sesiones'),
          _metric(1, 'Mock exam', 'exams'),
        ]),
        _answer([
          _metric(0, 'Learn 10 verbs', 'lists'),
          _metric(1, 'Mock exam', 'exams'),
        ]),
      ],
    });
    final maps = await _indicators(ai);

    expect(ai.phases.where((p) => p == 'metrics').length, 2);
    expect(ai.promptsOf('metrics').last, contains('"Study verbs"'));
    expect([for (final m in maps) m['unit']], ['lists', 'exams']);
  });

  test('nothing wrong: one call; a failed retry keeps the first answer',
      () async {
    final clean = _ScriptedAi(splits: _twoParts, replies: {
      'metrics': [
        _answer([
          _metric(0, 'Learn 10 verbs', 'lists'),
          _metric(1, 'Mock exam', 'exams'),
        ]),
      ],
    });
    await _indicators(clean);
    expect(clean.phases.where((p) => p == 'metrics').length, 1);

    final broken = _ScriptedAi(splits: _twoParts, replies: {
      'metrics': [
        _answer([_metric(0, 'Study verbs', 'hours')]),
        'not json',
      ],
    });
    final maps = await _indicators(broken);
    expect(maps.single['name'], 'Study verbs');
  });

  test('a whole subject per rep asks again for smaller parts', () async {
    final ai = _ScriptedAi(splits: _twoParts, replies: {
      'metrics': [
        _answer([
          _metric(0, 'Study one subject', 'subject passed')
            ..['minutes_per_unit'] = 1800,
          _metric(1, 'Mock exam', 'exams'),
        ]),
        _answer([
          _metric(0, 'Learn verb topics', 'topic'),
          _metric(1, 'Mock exam', 'exams'),
        ]),
      ],
    });
    final maps = await _indicators(ai);

    expect(ai.promptsOf('metrics').last, contains('"Study one subject"'));
    expect([for (final m in maps) m['unit']], ['topic', 'exams']);
  });

  test('a big one-time job counted as one short rep asks again', () async {
    final ai = _ScriptedAi(splits: {
      'the goal itself': _parts(['Build the walls', 'Paint']),
      'Build the walls': {'actionable': true, 'once': true, 'minutes': 2400},
    }, replies: {
      'metrics': [
        _answer([
          _metric(0, 'Build a wall', 'wall built')
            ..['target'] = 1
            ..['minutes_per_unit'] = 120,
          _metric(1, 'Paint a room', 'room'),
        ]),
        _answer([
          _metric(0, 'Build a wall stretch', 'stretch built')
            ..['target'] = 20
            ..['minutes_per_unit'] = 90,
          _metric(1, 'Paint a room', 'room'),
        ]),
      ],
    });
    final maps = await _indicators(ai);

    expect(ai.promptsOf('metrics').first, contains('"minutes":2400'));
    expect(ai.promptsOf('metrics').last, contains('"Build a wall"'));
    expect(maps.first['target'], 20);
  });

  test('code works out a repeated target from times a week and each time',
      () async {
    final ai = _ScriptedAi(splits: {
      'the goal itself': _parts(['Long runs', 'Find a race']),
      'Find a race': {'actionable': true, 'once': true},
    }, replies: {
      'metrics': [
        _answer([
          // The AI's own total (32) is wrong; 1 a week × 20 km is not.
          _metric(0, 'Long run', 'km')
            ..['target'] = 32
            ..['per_week'] = 1
            ..['each'] = 20
            ..['minutes_per_unit'] = 6,
          // Done once: per_week is ignored.
          _metric(1, 'Find a race', 'race found')
            ..['target'] = 1
            ..['per_week'] = 1
            ..['each'] = 1,
        ]),
      ],
    });
    final maps = await _indicators(ai);
    // _indicators sets the deadline 120 days ahead (119 whole days left).
    expect(maps.first['target'],
        anyOf((119 / 7 * 20).ceil(), (120 / 7 * 20).ceil()));
    expect(maps.last['target'], 1);
  });

  test('targetFromWeeks', () {
    Map<String, dynamic> m(Map<String, dynamic> x) => {'target': 5, ...x};
    final twice = m({'per_week': 2, 'each': 1});
    AiService.targetFromWeeks(twice, 364);
    expect(twice['target'], 104);
    // Missing numbers or a daily habit keep the AI's target.
    for (final x in [
      m({'per_week': 2}),
      m({'per_week': 0, 'each': 3}),
      m({'per_week': 1, 'each': 1, 'once_per_day': true}),
    ]) {
      AiService.targetFromWeeks(x, 364);
      expect(x['target'], 5);
    }
  });

  test('a repeated part counted once asks again', () async {
    final ai = _ScriptedAi(splits: _twoParts, replies: {
      'metrics': [
        _answer([
          _metric(0, 'Learn verbs', 'verb')..['target'] = 1,
          _metric(1, 'Mock exam', 'exams'),
        ]),
        _answer([
          _metric(0, 'Learn verbs', 'verb')..['target'] = 100,
          _metric(1, 'Mock exam', 'exams'),
        ]),
      ],
    });
    final maps = await _indicators(ai);

    expect(ai.promptsOf('metrics').last, contains('the target is 1'));
    expect(maps.first['target'], 100);
  });

  test('goals made from one line are found; a heading with a list is not', () {
    const text = 'Move to Germany and find a web developer job\n'
        'GERMAN\n- Goal: B2\n- Now: A2';
    expect(
        AiService.splitLines(text, [
          {'name': 'Move', 'text': 'Move to Germany'},
          {'name': 'Job', 'text': 'find a web developer job'},
          {'name': 'German', 'text': 'GERMAN\n- Goal: B2\n- Now: A2'},
        ]).single,
        allOf(contains('["Move","Job"]'),
            contains('"Move to Germany and find a web developer job"')));
    expect(
        AiService.splitLines(text, [
          {'name': 'Move', 'text': text.split('\n').first},
          {'name': 'German', 'text': 'GERMAN\n- Goal: B2\n- Now: A2'},
        ]),
        isEmpty);
  });

  test('names used twice get their part', () async {
    final twice = _answer([
      _metric(0, 'Study one subject', 'topic'),
      _metric(1, 'Study one subject', 'topic'),
    ]);
    final ai = _ScriptedAi(splits: _twoParts, replies: {
      // The retry still repeats them: the first answer is kept.
      'metrics': [twice, jsonDecode(jsonEncode(twice)) as Object],
    });
    final maps = await _indicators(ai);

    expect(ai.promptsOf('metrics').last, contains('more than once'));
    expect([
      for (final m in maps) m['name']
    ], [
      'Study one subject · Irregular verbs',
      'Study one subject · Mock exams',
    ]);
  });

  test('objectives: one call for the goals, then each its own breakdown',
      () async {
    final ai = _ScriptedAi(
      splits: _twoParts,
      replies: {
        'objectives': [
          {
            'objectives': [
              {
                'name': 'Pass B2',
                'unit': 'exam',
                'goal': 1,
                'deadline': '2030-06-01',
              },
              // No name: left out before its breakdown.
              {'deadline': '2030-06-01'},
            ],
          },
        ],
        'metrics': [
          _answer([
            _metric(0, 'Learn 10 verbs', 'lists'),
            _metric(1, 'Mock exam', 'exams'),
          ]),
        ],
      },
    );
    final goals = await ai.generateObjectives(
        text: 'Pass B2', cfg: const UserConfig(), now: DateTime(2030, 1, 1));

    expect(ai.phases, ['objectives', 'split', 'split', 'split', 'metrics']);
    expect(goals.single.name, 'Pass B2');
    expect(goals.single.sequential, isFalse);
    expect(goals.single.description, contains('About 50 hours'));
    expect([
      for (final s in goals.single.metrics.first.milestones) (s.at, s.title)
    ], [
      (10.0, 'Irregular verbs'),
    ]);
  });

  test(
      'parts of the user\'s list left whole next to split mates are asked '
      'again', () async {
    final ai = _ScriptedAi(
      splits: {
        'the goal itself': {
          ..._parts(['Subject A', 'Subject B', 'Subject C']),
          'from_list': true,
        },
        'Subject A': _parts(['Lessons of A', 'Past exams of A']),
        // Whole: asked again, told how "Subject A" was split.
        'Subject B': {'actionable': true, 'once': false},
        // A short one-time job: never asked again.
        'Subject C': {'actionable': true, 'once': true, 'minutes': 30},
      },
      splitsAgain: {
        'Subject B': _parts(['Lessons of B', 'Past exams of B']),
      },
      replies: {
        'metrics': [
          _answer([
            for (final (i, n) in [
              'Lesson A',
              'Exam A',
              'Lesson B',
              'Exam B',
              'C done'
            ].indexed)
              _metric(i, n, 'piece'),
          ]),
        ],
      },
    );
    await _indicators(ai);

    final again = ai
        .promptsOf('split')
        .where((p) => p.contains('split this one the same way'))
        .toList();
    expect(again.length, 1);
    expect(again.single, contains('Part: Subject B'));
    expect(again.single, contains('Lessons of A'));
    final metricsPrompt = ai.promptsOf('metrics').single;
    expect(metricsPrompt, contains('"area":"Lessons of B"'));
    expect(metricsPrompt, isNot(contains('"area":"Subject B"')));
  });

  test(
      'subjects of the user\'s list split alike keep the same parts; the '
      'last is not left whole', () async {
    final ai = _ScriptedAi(
      splits: {
        // The AI uses the user's list but doesn't say so.
        'the goal itself':
            _parts(['Pass Logic', 'Pass Statistics', 'Pass Information']),
        for (final s in ['Logic', 'Statistics', 'Information'])
          'Pass $s': _parts(['Study the course materials', 'Draft the PEC']),
      },
      replies: {
        'metrics': [
          _answer([for (var i = 0; i < 6; i++) _metric(i, 'Do $i', 'piece')]),
        ],
      },
    );
    await ai.generateIndicators(
      objectiveName: 'UNED degree',
      objectiveDescription:
          'Pass all:\n- Logic\n- Statistics\n- Information processing',
      objectiveUnit: 'subject',
      objectiveGoal: 3,
      objectiveDeadline: DateTime.now().add(const Duration(days: 200)),
      cfg: const UserConfig(),
    );

    final metricsPrompt = ai.promptsOf('metrics').single;
    // Each subject keeps both its parts: none is "Pass X" as one task.
    expect(
        RegExp('"area":"Study the course materials"').allMatches(metricsPrompt),
        hasLength(3));
    expect(metricsPrompt, isNot(contains('"area":"Pass Information"')));
  });

  test('the goal\'s branches carry what they wait for', () async {
    final ai = _ScriptedAi(
      splits: {
        'the goal itself': {
          ..._parts(['Make the hole', 'Insulate the roof', 'Build walls']),
          'from_list': true,
          'needs': {
            'Build walls': ['Insulate the roof', 'Build walls', 'Nothing'],
          },
        },
        'Build walls': _parts(['Lay bricks', 'Plaster the walls']),
      },
      replies: {
        'metrics': [
          _answer([
            _metric(0, 'Cut the hole', 'hole')..['target'] = 1,
            _metric(1, 'Insulate a m²', 'm²'),
            _metric(2, 'Lay a row', 'row'),
            _metric(3, 'Plaster a m²', 'm²'),
          ]),
        ],
      },
    );
    final maps = await _indicators(ai);
    final needs = {for (final m in maps) m['name']: m['needs']};
    expect(needs['Cut the hole'], isEmpty);
    expect(needs['Insulate a m²'], isEmpty);
    // Both tasks of the walls wait for the roof, and only for it.
    expect(needs['Lay a row'], ['Insulate the roof']);
    expect(needs['Plaster a m²'], ['Insulate the roof']);
  });

  test(
      'a goal in order is step by step, in the tree\'s order, and a part '
      'with its own date is due then', () async {
    final ai = _ScriptedAi(
      splits: {
        'the goal itself': {
          ..._parts(['Make the hole', 'Build walls']),
          'from_list': true,
          'by': {'Make the hole': '2030-03-01', 'Not a part': '2030-02-01'},
        },
        'Make the hole': {'actionable': true, 'once': true},
      },
      replies: {
        'objectives': [
          {
            'objectives': [
              {
                'name': 'Works',
                'unit': 'jobs',
                'goal': 2,
                'deadline': '2030-12-31',
                'in_order': true,
              },
            ],
          },
        ],
        'metrics': [
          // The AI lists them out of order.
          _answer([
            _metric(1, 'Lay a row of bricks', 'row'),
            _metric(0, 'Cut the hole', 'hole')..['target'] = 1,
          ]),
        ],
      },
    );
    final goals = await ai.generateObjectives(
        text: 'Works, in this order',
        cfg: const UserConfig(),
        now: DateTime(2030, 1, 1));

    final g = goals.single;
    expect(g.sequential, isTrue);
    expect([for (final m in g.metrics) m.name],
        ['Cut the hole', 'Lay a row of bricks']);
    // The hole is due by its own date; the walls by the goal's.
    expect(g.metrics.first.deadline.isAfter(DateTime(2030, 3, 1)), isFalse);
    expect(g.metrics.last.deadline, DateTime(2030, 12, 31));
    // The path tree tells phase 2 the hole's date.
    expect(ai.promptsOf('metrics').single, contains('"due":"2030-03-01"'));
  });

  test('the user\'s own list and its headings are found', () {
    const text = 'Goal: UNED\nThe user wrote:\nUNED (aprobar todas)\n'
        '- Meta: 6 asignaturas\n'
        '1er cuatrimestre:\n'
        '- 71031033 Lógica y Estructuras Discretas (6 ECTS)\n'
        '- 71032038 Modelado de la Información (6 ECTS)\n'
        '2º cuatrimestre:\n'
        '1. Introducción a la Inteligencia Artificial\n'
        'Target: 6 asignaturas\nDeadline: 2027-09-30';
    final list = AiService.userList(text);
    // "- Meta: ..." describes the goal; it is no part of it.
    expect(list, [
      '71031033 Lógica y Estructuras Discretas (6 ECTS)',
      '71032038 Modelado de la Información (6 ECTS)',
      'Introducción a la Inteligencia Artificial',
    ]);
    expect(
        AiService.listHeadings(text), ['1er cuatrimestre', '2º cuatrimestre']);
    expect(
        AiService.listItemsUsed(
            list, ['Estudiar temas de cada asignatura', 'Aprobar exámenes']),
        0);
    expect(
        AiService.listItemsUsed(
            list, ['Aprobar Lógica', 'Aprobar Modelado', 'Estudiar temas']),
        2);
  });

  test('the bottom parts come back in the tree\'s order', () {
    BreakdownLeaf leaf(String t, List<String> above) => (
          title: t,
          once: false,
          minutes: null,
          above: above,
          by: null,
          needs: const <String>[]
        );
    final ranks = {'A': 0, 'B': 1, 'A\u0001a1': 0, 'A\u0001a2': 1};
    final out = AiService.treeOrder([
      leaf('B', []),
      leaf('a2', ['A']),
      leaf('a1', ['A']),
    ], (path) => ranks[path.join('\u0001')]);
    expect([for (final l in out) l.title], ['a1', 'a2', 'B']);
  });

  test('the review removes repeats, and a join left with one part goes',
      () async {
    final ai = _ScriptedAi(
      splits: {
        'the goal itself': _parts(['Practice', 'Exam']),
        'Practice': _parts(['Solve problems', 'Do exercises']),
        'Exam': _parts(['Sign up', 'Check the room']),
        'Sign up': {'actionable': true, 'once': true},
      },
      replies: {
        // 4 = "Check the room": busywork.
        'review': [
          {
            'remove': [4]
          }
        ],
        'metrics': [
          _answer([
            _metric(0, 'Solve a problem', 'problem'),
            _metric(1, 'Do an exercise', 'exercise'),
            _metric(2, 'Sign up', 'sign-up')..['target'] = 1,
          ]),
        ],
      },
    );
    final maps = await _indicators(ai);

    expect(ai.phases.where((p) => p == 'review').length, 1);
    final metricsPrompt = ai.promptsOf('metrics').single;
    expect(metricsPrompt, isNot(contains('Check the room')));
    // "Exam" now holds only "Sign up", so "Sign up" hangs from the goal.
    expect([
      for (final m in maps) m['groups']
    ], [
      ['Practice'],
      ['Practice'],
      <String>[],
    ]);
  });

  test('a review removing half the parts or more is ignored', () async {
    final ai = _ScriptedAi(
      splits: {
        'the goal itself': _parts(['A', 'B', 'C', 'D']),
      },
      replies: {
        'review': [
          {
            'remove': [1, 2]
          }
        ],
        'metrics': [
          _answer([for (var i = 0; i < 4; i++) _metric(i, 'Do $i', 'thing')]),
        ],
      },
    );
    await _indicators(ai);
    expect(
        RegExp('"area"').allMatches(ai.promptsOf('metrics').single).length, 4);
  });

  test('a part is its one milestone, even when the AI repeats it', () async {
    final ai = _ScriptedAi(
      splits: {
        'the goal itself': _parts(['Daily puzzles', 'Endgames'])
      },
      replies: {
        'metrics': [
          _answer([
            _metric(0, 'Solve puzzles', 'puzzle', milestones: [
              {'at': 3, 'title': 'Daily puzzles'},
              {'at': 6, 'title': 'Daily puzzles'},
              {'at': 10, 'title': 'Daily puzzles'},
            ]),
            _metric(1, 'Study an endgame', 'endgame'),
          ]),
        ],
      },
    );
    final maps = await _indicators(ai);
    expect([
      for (final s in maps.first['milestones'] as List<Milestone>)
        (s.at, s.title)
    ], [
      (10.0, 'Daily puzzles'),
    ]);
  });
}
