import 'package:ai_calendar/db/daos/day_plan_dao.dart';
import 'package:ai_calendar/l10n/app_localizations.dart';
import 'package:ai_calendar/models/models.dart';
import 'package:ai_calendar/widgets/catch_up_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Keeps each block's answer and every call, like the real one's rules.
class _FakeDao implements DayPlanDao {
  final answers = <int, BlockOutcome>{};
  final reps = <int, double?>{};
  final calls = <String>[];

  /// The block whose save fails, if any.
  int? failOn;

  void _save(int id, BlockOutcome outcome, double? r) {
    if (id == failOn) throw StateError('disk full');
    answers[id] = outcome;
    reps[id] = r;
  }

  @override
  Future<bool> confirmPastBlock(int blockId, BlockOutcome outcome,
      {double? reps, DateTime? now}) async {
    calls.add('confirm $blockId ${outcome.name}');
    _save(blockId, outcome, reps);
    return true;
  }

  @override
  Future<bool> changePastBlock(int blockId, BlockOutcome outcome,
      {double? reps, DateTime? now}) async {
    calls.add('change $blockId ${outcome.name}');
    _save(blockId, outcome, reps);
    return true;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

DayBlock _block(int id) => DayBlock(
      id: id,
      start: const TimeOfDay(hour: 9, minute: 0),
      end: const TimeOfDay(hour: 10, minute: 0),
      action: ActionType.learning,
      description: 'Block $id',
      priority: 1,
      origin: 'indicator',
      metricId: 1,
      reps: 5,
    );

void main() {
  Future<_FakeDao> pump(WidgetTester tester, List<int> ids) async {
    tester.view.physicalSize = const Size(1200, 3000);
    addTearDown(tester.view.resetPhysicalSize);
    final dao = _FakeDao();
    await tester.pumpWidget(MaterialApp(
      locale: const Locale('en'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: CatchUpSheet(
          byDay: {DateTime(2030, 1, 7): [for (final i in ids) _block(i)]},
          dayPlanDao: dao,
        ),
      ),
    ));
    return dao;
  }

  Finder chip(int id, BlockOutcome o) =>
      find.byKey(Key('catchUp_${id}_${o.name}'));

  bool selected(WidgetTester tester, int id, BlockOutcome o) =>
      tester.widget<ChoiceChip>(chip(id, o)).selected;

  bool canContinue(WidgetTester tester) =>
      tester.widget<FilledButton>(find.byType(FilledButton)).onPressed != null;

  testWidgets('an answer pressed by mistake can be changed', (tester) async {
    final dao = await pump(tester, [1]);

    await tester.tap(chip(1, BlockOutcome.skipped));
    await tester.pumpAndSettle();
    expect(selected(tester, 1, BlockOutcome.skipped), isTrue);

    await tester.tap(chip(1, BlockOutcome.done));
    await tester.pumpAndSettle();
    expect(selected(tester, 1, BlockOutcome.done), isTrue);
    expect(selected(tester, 1, BlockOutcome.skipped), isFalse);
    expect(dao.calls, ['confirm 1 skipped', 'change 1 done']);
    expect(dao.answers[1], BlockOutcome.done);
  });

  testWidgets('pressing the current answer again saves nothing',
      (tester) async {
    final dao = await pump(tester, [1]);
    await tester.tap(chip(1, BlockOutcome.done));
    await tester.pumpAndSettle();
    await tester.tap(chip(1, BlockOutcome.done));
    await tester.pumpAndSettle();
    expect(dao.calls, ['confirm 1 done']);
    expect(selected(tester, 1, BlockOutcome.done), isTrue);
  });

  testWidgets('Part can be corrected, starting from the reps entered',
      (tester) async {
    final dao = await pump(tester, [1]);
    await tester.tap(chip(1, BlockOutcome.partial));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '2');
    await tester.pump();
    await tester.tap(find.text('Confirm'));
    await tester.pumpAndSettle();
    expect(dao.reps[1], 2);
    expect(find.text('Part · 2'), findsOneWidget);

    await tester.tap(chip(1, BlockOutcome.partial));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(TextField, '2'), findsOneWidget);
    await tester.enterText(find.byType(TextField), '4');
    await tester.pump();
    await tester.tap(find.text('Confirm'));
    await tester.pumpAndSettle();
    expect(dao.reps[1], 4);
    expect(dao.calls.last, 'change 1 partial');
    expect(find.text('Part · 4'), findsOneWidget);
  });

  testWidgets('All done answers every block and turns on Plan today',
      (tester) async {
    final dao = await pump(tester, [1, 2, 3]);
    expect(canContinue(tester), isFalse);

    await tester.tap(find.byKey(const Key('catchUpAllDone')));
    await tester.pumpAndSettle();

    expect(dao.answers, {
      1: BlockOutcome.done,
      2: BlockOutcome.done,
      3: BlockOutcome.done,
    });
    expect(canContinue(tester), isTrue);
  });

  testWidgets('All skipped replaces earlier answers, and All done undoes it',
      (tester) async {
    final dao = await pump(tester, [1, 2]);
    await tester.tap(chip(1, BlockOutcome.done));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('catchUpAllSkipped')));
    await tester.pumpAndSettle();
    expect(dao.answers,
        {1: BlockOutcome.skipped, 2: BlockOutcome.skipped});
    expect(dao.calls, [
      'confirm 1 done',
      'change 1 skipped',
      'confirm 2 skipped',
    ]);

    await tester.tap(find.byKey(const Key('catchUpAllDone')));
    await tester.pumpAndSettle();
    expect(dao.answers, {1: BlockOutcome.done, 2: BlockOutcome.done});
    expect(selected(tester, 2, BlockOutcome.done), isTrue);
  });

  testWidgets('All done stops at a failed save and says so', (tester) async {
    final dao = await pump(tester, [1, 2, 3]);
    dao.failOn = 2;
    await tester.tap(find.byKey(const Key('catchUpAllDone')));
    await tester.pumpAndSettle();
    expect(dao.answers.keys, [1]);
    expect(find.byType(SnackBar), findsOneWidget);
    expect(canContinue(tester), isFalse);

    // The buttons work again, so it can be retried.
    dao.failOn = null;
    await tester.tap(find.byKey(const Key('catchUpAllDone')));
    await tester.pumpAndSettle();
    expect(dao.answers.keys, [1, 2, 3]);
    expect(canContinue(tester), isTrue);
  });

  testWidgets('one block has no All buttons', (tester) async {
    await pump(tester, [1]);
    expect(find.byKey(const Key('catchUpAllDone')), findsNothing);
    expect(find.byKey(const Key('catchUpAllSkipped')), findsNothing);
  });
}
