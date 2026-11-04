// The "When" field of an indicator in the goal form.
import 'package:ai_calendar/db/daos/objective_dao.dart';
import 'package:ai_calendar/db/daos/user_config_dao.dart';
import 'package:ai_calendar/l10n/app_localizations.dart';
import 'package:ai_calendar/models/models.dart';
import 'package:ai_calendar/screens/objective_form_screen.dart';
import 'package:ai_calendar/services/ai_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeObjectives implements ObjectiveDao {
  List<IndicatorEdit>? saved;

  @override
  Future<void> updateObjectiveWithIndicators(
      Objective objective, List<IndicatorEdit> edits) async {
    saved = edits;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeConfig implements UserConfigDao {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  Objective objective({String? from, String? to, double minutes = 30}) =>
      Objective(
        id: 1,
        name: 'Health',
        unit: 'walks',
        goal: 50,
        deadline: DateTime(2030, 12, 31),
        metrics: [
          Metric(
            id: 7,
            ObjectiveId: 1,
            name: 'Walk',
            unit: 'walks',
            actionDescription: '',
            target: 50,
            startDate: DateTime(2030, 1, 1),
            deadline: DateTime(2030, 12, 31),
            timePerAction: minutes,
            timeFrom: from,
            timeTo: to,
          ),
        ],
      );

  Future<_FakeObjectives> pump(WidgetTester tester, Objective o) async {
    tester.view.physicalSize = const Size(1200, 12000);
    addTearDown(tester.view.resetPhysicalSize);
    final dao = _FakeObjectives();
    await tester.pumpWidget(MaterialApp(
      locale: const Locale('en'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      // A route to pop back to when saving.
      home: Builder(
        builder: (context) => TextButton(
          child: const Text('open'),
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ObjectiveFormScreen(
                objective: o,
                aiService: AiService(),
                objectiveDao: dao,
                userConfigDao: _FakeConfig(),
              ),
            ),
          ),
        ),
      ),
    ));
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    return dao;
  }

  Future<void> choose(WidgetTester tester, String current, String option) async {
    await tester.tap(find.text(current).hitTestable());
    await tester.pumpAndSettle();
    await tester.tap(find.text(option).hitTestable().last);
    await tester.pumpAndSettle();
  }

  Future<void> save(WidgetTester tester) async {
    await tester.tap(find.byType(FilledButton).hitTestable().last);
    await tester.pumpAndSettle();
  }

  testWidgets('choosing Morning saves it until 14:00', (tester) async {
    final dao = await pump(tester, objective());
    await choose(tester, 'Any time', 'Morning (– 14:00)');
    await save(tester);
    final m = dao.saved!.single.metric;
    expect(m.timeFrom, isNull);
    expect(m.timeTo, '14:00');
  });

  testWidgets('saved hours show, and Any time clears them', (tester) async {
    final dao = await pump(tester, objective(from: '20:00'));
    await choose(tester, 'Evening (20:00 –)', 'Any time');
    await save(tester);
    final m = dao.saved!.single.metric;
    expect(m.timeFrom, isNull);
    expect(m.timeTo, isNull);
  });

  testWidgets('custom hours open two pickers and can be edited again',
      (tester) async {
    final dao = await pump(tester, objective());
    await choose(tester, 'Any time', 'Custom hours');
    expect(find.text('Start'), findsOneWidget);
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(find.text('End'), findsOneWidget);
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(find.text('Custom hours (09:00 – 10:00)'), findsOneWidget);

    // Choosing the selected option again still asks.
    await choose(tester, 'Custom hours (09:00 – 10:00)',
        'Custom hours (09:00 – 10:00)');
    expect(find.text('Start'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('Custom hours (09:00 – 10:00)'), findsOneWidget);

    await save(tester);
    final m = dao.saved!.single.metric;
    expect(m.timeFrom, '09:00');
    expect(m.timeTo, '10:00');
  });

  testWidgets('cancelling the picker keeps what was chosen', (tester) async {
    await pump(tester, objective());
    await choose(tester, 'Any time', 'Custom hours');
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('Any time'), findsOneWidget);
  });

  testWidgets('hours shorter than one rep do not save', (tester) async {
    final dao = await pump(
        tester, objective(from: '09:00', to: '09:30', minutes: 60));
    await save(tester);
    expect(find.text('These hours are shorter than one rep.'), findsOneWidget);
    expect(dao.saved, isNull);
  });

  Objective twoIndicators({bool sequential = false}) {
    final o = objective();
    final walk = o.metrics.single;
    return Objective(
      id: o.id,
      name: o.name,
      unit: o.unit,
      goal: o.goal,
      deadline: o.deadline,
      sequential: sequential,
      metrics: [walk, walk.copyWith(id: 8, name: 'Run')],
    );
  }

  testWidgets('the Priority switch saves for that indicator only',
      (tester) async {
    final dao = await pump(tester, twoIndicators());
    await tester.tap(find.byKey(const Key('indicatorPriority')).first);
    await tester.pump();
    await save(tester);
    expect(dao.saved!.map((e) => e.metric.isPriority), [true, false]);
  });

  testWidgets('no Priority switch with nothing to have priority over',
      (tester) async {
    await pump(tester, objective());
    expect(find.byKey(const Key('indicatorPriority')), findsNothing);
  });

  testWidgets('no Priority switch when the indicators go in order',
      (tester) async {
    await pump(tester, twoIndicators(sequential: true));
    expect(find.byKey(const Key('indicatorPriority')), findsNothing);
  });

  testWidgets('the check uses the rep as split when saving', (tester) async {
    // 3 hours becomes reps of 90 minutes, which fit in 2 hours.
    final dao = await pump(
        tester, objective(from: '09:00', to: '11:00', minutes: 180));
    await save(tester);
    expect(dao.saved, isNotNull);
  });
}
