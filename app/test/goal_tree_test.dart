import 'dart:convert';
import 'dart:io';

import 'package:ai_calendar/db/daos/objective_dao.dart';
import 'package:ai_calendar/db/daos/user_config_dao.dart';
import 'package:ai_calendar/l10n/app_localizations.dart';
import 'package:ai_calendar/models/models.dart';
import 'package:ai_calendar/screens/goal_tree_screen.dart';
import 'package:ai_calendar/services/ai_service.dart';
import 'package:ai_calendar/utils/rep_split.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeAi extends AiService {
  _FakeAi(this.answer, {this.joins});
  final Map<int, List<Milestone>> Function(Objective) answer;
  final Map<int, List<String>> Function(Objective)? joins;
  Objective? asked;
  Objective? askedJoins;

  @override
  Future<Map<int, List<String>>> generateGroups({
    required Objective objective,
    required UserConfig cfg,
    Locale? locale,
  }) async {
    askedJoins = objective;
    return joins?.call(objective) ??
        {for (final m in objective.metrics) m.id!: const <String>[]};
  }

  @override
  Future<Map<int, List<Milestone>>> generateMilestones({
    required Objective objective,
    required UserConfig cfg,
    Locale? locale,
  }) async {
    asked = objective;
    return answer(objective);
  }
}

/// Remakes a tapped part into [made], keeping what it was asked.
class _RedoAi extends AiService {
  _RedoAi(this.made);
  final List<Metric> made;
  (String, bool)? asked;

  @override
  Future<List<Metric>> redoPart({
    required Objective objective,
    required Metric metric,
    required String title,
    required bool otherWay,
    required UserConfig cfg,
    Locale? locale,
  }) async {
    asked = (title, otherWay);
    return made;
  }

  bool rebuilt = false;

  @override
  Future<List<Metric>> rebuildGoal({
    required Objective objective,
    required UserConfig cfg,
    Locale? locale,
  }) async {
    rebuilt = true;
    return made;
  }
}

class _FakeObjectives implements ObjectiveDao {
  Map<int, List<Milestone>>? saved;
  Map<int, List<String>>? savedGroups;

  @override
  Future<void> setGroups(Map<int, List<String>> byMetric) async {
    savedGroups = byMetric;
  }

  @override
  Future<void> setMilestones(Map<int, List<Milestone>> byMetric) async {
    saved = byMetric;
  }

  final setCurrent = <int, double>{};
  List<IndicatorEdit>? edits;
  List<Objective> stored = const [];

  @override
  Future<void> setIndicatorCurrent(int metricId, double value) async {
    setCurrent[metricId] = value;
  }

  @override
  Future<void> updateObjectiveWithIndicators(
      Objective objective, List<IndicatorEdit> edits) async {
    this.edits = edits;
  }

  @override
  Future<List<Objective>> getObjectives() async => stored;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeConfig implements UserConfigDao {
  @override
  Future<UserConfig> getConfig() async => const UserConfig();

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Metric _metric(String name, double target, double current,
        {List<Milestone> milestones = const [],
        List<String> groups = const [],
        double minutes = 30}) =>
    Metric(
      id: name.hashCode,
      ObjectiveId: 1,
      name: name,
      unit: 'verbs',
      actionDescription: '',
      target: target,
      current: current,
      startDate: DateTime(2030),
      deadline: DateTime(2030, 6),
      timePerAction: minutes,
      milestones: milestones,
      groups: groups,
    );

/// Answers each AI call with the next of [replies], keeping the prompts.
class _ScriptedAi extends AiService {
  _ScriptedAi(this.replies);
  final List<Object> replies;
  final prompts = <String>[];

  @override
  Future<String> callModel(UserConfig cfg, String prompt,
      {required String systemPrompt, required int maxTokens}) async {
    prompts.add(prompt);
    final r = replies.removeAt(0);
    return r is String ? r : jsonEncode(r);
  }
}

final _fourIndicators = Objective(
  id: 1,
  name: 'Pass the degree',
  unit: '',
  goal: 1,
  deadline: DateTime(2030, 6),
  metrics: [
    for (var i = 1; i <= 4; i++)
      Metric(
        id: i,
        ObjectiveId: 1,
        name: 'Subject $i',
        unit: 'passed subject',
        actionDescription: '',
        target: 1,
        startDate: DateTime(2030),
        deadline: DateTime(2030, 6),
        timePerAction: 60,
      ),
  ],
);

void main() {
  group('Milestone', () {
    test('parses, sorts, drops bad and out-of-range ones', () {
      final list = Milestone.listFrom([
        {'at': 100, 'title': 'All verbs'},
        {'at': '40', 'title': 'First 40'},
        {'at': 40, 'title': 'Repeated at'},
        {'at': 0, 'title': 'Zero'},
        {'at': 10, 'title': ''},
        {'at': 500, 'title': 'Past the target'},
        'not a map',
      ], target: 100);
      expect([for (final m in list) m.at], [40, 100]);
      expect(list.first.title, 'First 40');
    });

    test('round-trips through the metrics row', () {
      final m = _metric('Verbs', 100, 0, milestones: const [
        Milestone(at: 50, title: 'Half'),
        Milestone(at: 100, title: 'All'),
      ]);
      final back = Metric.fromMap(m.toMap());
      expect([for (final s in back.milestones) (s.at, s.title)],
          [(50.0, 'Half'), (100.0, 'All')]);
      expect(_metric('X', 1, 0).toMap()['milestones'], isNull);
    });

    test('move with the target when the dose scales it up', () {
      final m = <String, dynamic>{
        'name': 'Lessons',
        'target': 10,
        'minutes_per_unit': 60,
        'milestones': Milestone.listFrom([
          {'at': 5, 'title': 'Half the lessons'},
          {'at': 10, 'title': 'All lessons'},
        ]),
      };
      AiService.applyDose([m], 100, 180); // 100 h → 100 lessons
      final target = (m['target'] as num).toDouble();
      final list = m['milestones'] as List<Milestone>;
      expect(target, greaterThanOrEqualTo(80));
      expect(list.last.at, target);
      expect(list.first.at, (target / 2).ceilToDouble());
    });

    test('scale with a split rep', () {
      final m = splitLongRep(_metric('Books', 4, 0,
          minutes: 600,
          milestones: const [Milestone(at: 2, title: 'Two books')]));
      expect(m.target, 20);
      expect(m.milestones.single.at, 10);
    });
  });

  group('Periods of time', () {
    test('are spotted in join and milestone titles', () {
      for (final t in [
        'Semester 1 passed',
        'Primer cuatrimestre aprobado',
        'Year 2 done',
        'Week 3',
        'Erstes Semester',
        '30 days in a row',
      ]) {
        expect(AiService.namesPeriod(t), isTrue, reason: t);
      }
      for (final t in [
        'Maths foundations',
        'Ready for the exams',
        'You know the 100 irregular verbs',
        'Fundamentos de IA',
        'Mesa de trabajo', // "mes" only as a whole word
      ]) {
        expect(AiService.namesPeriod(t), isFalse, reason: t);
      }
    });

    test('joins named by periods are asked again, once', () async {
      final ai = _ScriptedAi([
        {
          'joins': [
            {
              'title': 'Semester 1 passed',
              'indicators': [1, 2]
            },
            {
              'title': 'Semester 2 passed',
              'indicators': [3, 4]
            },
          ]
        },
        {
          'joins': [
            {
              'title': 'Maths foundations',
              'indicators': [1, 2]
            },
            {
              'title': 'AI core',
              'indicators': [3, 4]
            },
          ]
        },
      ]);
      final out = await ai.generateGroups(
          objective: _fourIndicators, cfg: const UserConfig());
      expect(ai.prompts, hasLength(2));
      expect(ai.prompts.last, contains('"Semester 1 passed"'));
      expect(out[1], ['Maths foundations']);
    });

    test('periods the AI keeps are taken as required', () async {
      final again = {
        'joins': [
          {
            'title': 'Day 1 to 15',
            'indicators': [1, 2]
          },
          {
            'title': 'Day 16 to 30',
            'indicators': [3, 4]
          },
        ]
      };
      final ai = _ScriptedAi([again, again]);
      final out = await ai.generateGroups(
          objective: _fourIndicators, cfg: const UserConfig());
      expect(ai.prompts, hasLength(2));
      expect(out[1], ['Day 1 to 15']);
    });
  });

  group('Joins', () {
    test('round-trip through the metrics row', () {
      final m = _metric('Verbs', 1, 0, groups: const ['Grammar', 'Year 1']);
      expect(Metric.fromMap(m.toMap()).groups, ['Grammar', 'Year 1']);
      expect(_metric('X', 1, 0).toMap()['groups'], isNull);
    });

    test('nest, nearest join first', () {
      final out = AiService.groupsFromJoins([
        1,
        2,
        3,
        4,
        5
      ], [
        {
          'title': 'Semester 1',
          'indicators': [1, 2],
          'into': 'Year 1'
        },
        {
          'title': 'Semester 2',
          'indicators': [3, '4'],
          'into': 'year 1'
        },
        {'title': 'Year 1', 'indicators': [], 'into': ''},
        {
          'title': 'Exam ready',
          'indicators': [5, 99],
          'into': null
        },
      ]);
      // "Exam ready" has one part: dissolved, its indicator joins the goal.
      expect(out, {
        1: ['Semester 1', 'Year 1'],
        2: ['Semester 1', 'Year 1'],
        3: ['Semester 2', 'Year 1'],
        4: ['Semester 2', 'Year 1'],
        5: <String>[],
      });
    });

    test('a lone join under the goal is the goal itself: dissolved', () {
      final out = AiService.groupsFromJoins([
        1,
        2,
        3,
        4
      ], [
        {'title': 'All', 'indicators': [], 'into': ''},
        {
          'title': 'A',
          'indicators': [1, 2],
          'into': 'All'
        },
        {
          'title': 'B',
          'indicators': [3, 4],
          'into': 'All'
        },
      ]);
      expect(out[1], ['A']);
      expect(out[3], ['B']);
    });

    test('unknown parents go to the goal and loops are cut', () {
      final out = AiService.groupsFromJoins([
        1,
        2,
        3,
        4
      ], [
        {
          'title': 'A',
          'indicators': [1, 2],
          'into': 'B'
        },
        {
          'title': 'B',
          'indicators': [3, 4],
          'into': 'A'
        },
        {'title': 'C', 'indicators': [], 'into': 'Nowhere'},
      ]);
      // The loop is cut at A, leaving A the only part of the goal: A is
      // dissolved, so 1 and 2 join the goal next to B.
      expect(out, {
        1: <String>[],
        2: <String>[],
        3: ['B'],
        4: ['B'],
      });
    });
  });

  group('GoalTreeScreen', () {
    Future<void> pump(WidgetTester tester, Objective o) async {
      await tester.pumpWidget(MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: GoalTreeScreen(objective: o),
      ));
      await tester.pumpAndSettle();
    }

    final objective = Objective(
      id: 1,
      name: 'Pass B2',
      unit: '',
      goal: 1,
      deadline: DateTime(2030, 6),
      metrics: [
        _metric('Irregular verbs', 100, 60, milestones: const [
          Milestone(at: 50, title: 'You know 50 verbs'),
          Milestone(at: 100, title: 'You know all 100 verbs'),
        ]),
        _metric('Podcasts', 40, 0),
      ],
    );

    testWidgets('shows every step and the goal', (tester) async {
      await pump(tester, objective);
      expect(find.text('Pass B2'), findsOneWidget);
      expect(find.text('You know 50 verbs'), findsOneWidget);
      expect(find.text('You know all 100 verbs'), findsOneWidget);
      // Without milestones, the branch ends at the indicator itself.
      expect(find.text('Podcasts'), findsOneWidget);
      // The step being worked on shows the count.
      expect(find.text('60 / 100 verbs'), findsOneWidget);
      expect(find.byIcon(Icons.check), findsOneWidget);
    });

    testWidgets('tapping a step tells what is left', (tester) async {
      await pump(tester, objective);
      // 60 verbs done, on the step from 50 to 100: 20% of the way there.
      await tester.tap(find.text('20%'));
      await tester.pumpAndSettle();
      expect(find.text("You're here"), findsWidgets);
      expect(find.text('40 verbs to go'), findsOneWidget);
    });

    Future<void> pumpWith(WidgetTester tester, Objective o,
        {required ObjectiveDao dao, AiService? ai}) async {
      await tester.pumpWidget(MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: GoalTreeScreen(
            objective: o,
            objectiveDao: dao,
            aiService: ai,
            userConfigDao: _FakeConfig()),
      ));
      await tester.pumpAndSettle();
    }

    testWidgets('pinching zooms in, and stays zoomed', (tester) async {
      await pump(tester, objective);
      final viewer =
          tester.widget<InteractiveViewer>(find.byType(InteractiveViewer));
      final before = viewer.transformationController!.value.getMaxScaleOnAxis();
      final center = tester.getCenter(find.byType(InteractiveViewer));
      final a = await tester.startGesture(center - const Offset(20, 0));
      final b = await tester.startGesture(center + const Offset(20, 0));
      for (var i = 1; i <= 10; i++) {
        await a.moveTo(center - Offset(20.0 + i * 10, 0));
        await b.moveTo(center + Offset(20.0 + i * 10, 0));
        await tester.pump();
      }
      await a.up();
      await b.up();
      await tester.pumpAndSettle();
      final after = viewer.transformationController!.value.getMaxScaleOnAxis();
      expect(after, greaterThan(before * 2));
    });

    testWidgets('"Already done" on a part sets it to its target',
        (tester) async {
      final dao = _FakeObjectives();
      await pumpWith(tester, objective, dao: dao);
      await tester.tap(find.text('20%'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Already done'));
      await tester.pumpAndSettle();
      expect(dao.setCurrent, {'Irregular verbs'.hashCode: 100.0});
      expect(find.text('Tree updated'), findsOneWidget);
    });

    testWidgets('"Too vague" replaces the part with the AI\'s parts',
        (tester) async {
      final dao = _FakeObjectives();
      final split = _metric('Learn 10 verbs', 10, 0,
          milestones: const [Milestone(at: 10, title: 'Learn 10 verbs')],
          groups: const ['Podcasts']);
      dao.stored = [
        objective.copyWith(metrics: [objective.metrics.first, split])
      ];
      final ai = _RedoAi([split.copyWith(id: null)]);
      await pumpWith(tester, objective, dao: dao, ai: ai);
      // Podcasts, the part being worked on at 0%.
      await tester.tap(find.text('0%').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Too vague, split it'));
      await tester.pumpAndSettle();

      expect(ai.asked, ('Podcasts', false));
      // The part is dropped; the others are kept as they are.
      expect([for (final e in dao.edits!) e.metric.name],
          ['Irregular verbs', 'Learn 10 verbs']);
      expect(find.text('Learn 10 verbs'), findsOneWidget);
      expect(find.text('Tree updated'), findsOneWidget);
    });

    testWidgets('a step-by-step goal locks the later steps', (tester) async {
      await pump(tester, objective.copyWith(sequential: true));
      expect(find.byIcon(Icons.lock_outline), findsOneWidget);
    });

    testWidgets('"See the whole tree" fits a tall tree on screen',
        (tester) async {
      final tall = objective.copyWith(metrics: [
        _metric('Words', 1000, 0, milestones: [
          for (var i = 1; i <= 10; i++)
            Milestone(at: i * 100.0, title: 'You know ${i * 100} words'),
        ]),
        _metric('Podcasts', 40, 0),
        _metric('Essays', 20, 0),
        _metric('Mock exams', 8, 0),
      ]);
      await pump(tester, tall);
      await tester.tap(find.byTooltip('See the whole tree'));
      await tester.pumpAndSettle();
      final screen = tester.getRect(find.byType(InteractiveViewer));
      for (final text in ['You know 100 words', 'Pass B2', 'Mock exams']) {
        final r = tester.getRect(find.text(text));
        expect(screen.contains(r.topLeft) && screen.contains(r.bottomRight),
            isTrue,
            reason: '$text is off screen: $r in $screen');
      }
    });

    testWidgets('"Generate path" fills only the branches without one',
        (tester) async {
      final podcasts = objective.metrics[1];
      final ai = _FakeAi((o) => {
            podcasts.id!: const [
              Milestone(at: 20, title: 'You follow slow podcasts'),
              Milestone(at: 40, title: 'You follow native podcasts'),
            ],
          });
      final dao = _FakeObjectives();
      await tester.pumpWidget(MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: GoalTreeScreen(
          objective: objective,
          aiService: ai,
          objectiveDao: dao,
          userConfigDao: _FakeConfig(),
        ),
      ));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Generate path'));
      await tester.pumpAndSettle();
      // Only the indicator without milestones was asked for.
      expect([for (final m in ai.asked!.metrics) m.name], ['Podcasts']);
      expect(dao.saved!.keys, [podcasts.id]);
      expect(find.text('You follow slow podcasts'), findsOneWidget);
      expect(find.text('You follow native podcasts'), findsOneWidget);
      expect(find.text('Generate path'), findsNothing);
      expect(find.text('Path created'), findsOneWidget);
    });

    testWidgets(
        '"Regenerate path" breaks the whole goal down again, once confirmed',
        (tester) async {
      final full = objective.copyWith(sequential: true, metrics: [
        objective.metrics[0],
        objective.metrics[1].copyWith(
            milestones: const [Milestone(at: 40, title: 'Old title')]),
      ]);
      final part = _metric('Find a podcast', 1, 0,
          milestones: const [Milestone(at: 1, title: 'Find a podcast')]);
      final ai = _RedoAi([part.copyWith(id: null)]);
      final dao = _FakeObjectives()
        ..stored = [
          full.copyWith(sequential: false, metrics: [part])
        ];
      await pumpWith(tester, full, dao: dao, ai: ai);
      expect(find.text('Generate path'), findsNothing);

      // Cancelled: nothing changes.
      await tester.tap(find.byTooltip('Regenerate path'));
      await tester.pumpAndSettle();
      expect(find.text('Break the goal down again?'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(ai.rebuilt, isFalse);

      await tester.tap(find.byTooltip('Regenerate path'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, 'Regenerate path'));
      await tester.pumpAndSettle();
      expect(ai.rebuilt, isTrue);
      // Every old indicator goes; the new parts come in.
      expect([for (final e in dao.edits!) e.metric.name], ['Find a podcast']);
      expect(find.text('Old title'), findsNothing);
      expect(find.text('Find a podcast'), findsOneWidget);
    });

    testWidgets('roots meet in their joins, and joins in the goal',
        (tester) async {
      tester.view.physicalSize = const Size(1600, 1200);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await pump(
          tester,
          objective.copyWith(metrics: [
            _metric('Verbs', 10, 10, groups: const ['Grammar ready']),
            _metric('Tenses', 10, 2, groups: const ['Grammar ready']),
            _metric('Podcasts', 10, 0, groups: const ['Listening ready']),
            _metric('Films', 10, 0, groups: const ['Listening ready']),
          ]));
      double y(String t) => tester.getCenter(find.text(t)).dy;
      double x(String t) => tester.getCenter(find.text(t)).dx;
      expect(y('Grammar ready'), lessThan(y('Verbs')));
      expect(y('Pass B2'), lessThan(y('Grammar ready')));
      // A join sits between what meets in it.
      expect(x('Grammar ready'), inExclusiveRange(x('Verbs'), x('Tenses')));
      expect(x('Listening ready'), greaterThan(x('Tenses')));
      // All roots start on the bottom row.
      expect(y('Verbs'), y('Films'));
      // Half of "Grammar ready" (Verbs 100%, Tenses 20%) is 60%.
      expect(find.text('60%'), findsOneWidget);
    });

    testWidgets('"Generate path" also joins three roots or more',
        (tester) async {
      final three = objective.copyWith(metrics: [
        for (final m in objective.metrics)
          m.copyWith(milestones: [Milestone(at: m.target, title: m.name)]),
        _metric('Essays', 20, 0,
            milestones: const [Milestone(at: 20, title: 'Essays')]),
      ]);
      final ai = _FakeAi((o) => {},
          joins: (o) => {
                for (final m in o.metrics)
                  m.id!: [m.name == 'Essays' ? 'Writing' : 'Understanding'],
              });
      final dao = _FakeObjectives();
      await tester.pumpWidget(MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: GoalTreeScreen(
          objective: three,
          aiService: ai,
          objectiveDao: dao,
          userConfigDao: _FakeConfig(),
        ),
      ));
      await tester.pumpAndSettle();
      expect(find.textContaining("don't join up yet"), findsOneWidget);
      await tester.tap(find.text('Generate path'));
      await tester.pumpAndSettle();
      // Every milestone was there: only the joins were asked for.
      expect(ai.asked, isNull);
      expect(dao.savedGroups!.keys, hasLength(3));
      expect(find.text('Understanding'), findsOneWidget);
      expect(find.text('Generate path'), findsNothing);
    });

    testWidgets('a failed generation says so and keeps the button',
        (tester) async {
      final ai = _FakeAi((o) => throw const SocketException('offline'));
      await tester.pumpWidget(MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: GoalTreeScreen(
          objective: objective,
          aiService: ai,
          objectiveDao: _FakeObjectives(),
          userConfigDao: _FakeConfig(),
        ),
      ));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Generate path'));
      await tester.pumpAndSettle();
      expect(find.byType(SnackBar), findsOneWidget);
      expect(find.text('Generate path'), findsOneWidget);
    });

    testWidgets('lays out at 2x text on a narrow screen', (tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(MediaQuery(
        data: const MediaQueryData(
            size: Size(320, 640), textScaler: TextScaler.linear(2)),
        child: MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: GoalTreeScreen(objective: objective),
        ),
      ));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  });
}
