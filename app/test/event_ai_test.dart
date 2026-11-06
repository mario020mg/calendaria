import 'package:ai_calendar/db/daos/annual_event_dao.dart';
import 'package:ai_calendar/db/daos/user_config_dao.dart';
import 'package:ai_calendar/l10n/app_localizations.dart';
import 'package:ai_calendar/models/models.dart';
import 'package:ai_calendar/screens/event_form_screen.dart';
import 'package:ai_calendar/services/ai_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeAi extends AiService {
  _FakeAi(this.drafts);
  final List<EventDraft> drafts;
  String? text;

  @override
  Future<List<EventDraft>> generateEventDrafts({
    required String text,
    required UserConfig cfg,
    Locale? locale,
    DateTime? today,
  }) async {
    this.text = text;
    return drafts;
  }
}

class _FakeConfigDao implements UserConfigDao {
  @override
  Future<UserConfig> getConfig() async => const UserConfig();

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeEventDao implements AnnualEventDao {
  final saved = <AnnualEvent>[];

  /// The insert number that fails, if any.
  int? failOn;

  @override
  Future<AnnualEvent> insertEvent(AnnualEvent e) async {
    if (saved.length == failOn) throw StateError('disk full');
    saved.add(e);
    return e;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// [events] parsed as the AI's answer, with its usual wrapper.
List<EventDraft> _parse(String events) =>
    AiService.parseEventDrafts('{"events": [$events]}');

void main() {
  group('parseEventDrafts', () {
    test('reads every field', () {
      final d = AiService.parseEventDrafts('''
```json
{"events": [
 {"name": "Marathon", "month": 3, "day": 15, "year": 2027, "slot": null,
  "duration_minutes": 240, "prep_days": 30, "notes": "Valencia, 9:00",
  "min_activation": "intense",
  "post_actions": [{"description": "Stretch", "deadline_hours": 2,
                    "action_type": "exercise"}]}
]}
```''').single;
      expect(d.name, 'Marathon');
      expect((d.month, d.day, d.year), (3, 15, 2027));
      expect(d.durationMinutes, 240);
      expect(d.prepDays, 30);
      expect(d.notes, 'Valencia, 9:00');
      expect(d.minActivation, ActivationLevel.intense);
      expect(d.postActions.single.description, 'Stretch');
      expect(d.postActions.single.deadlineHours, 2);
      expect(d.postActions.single.actionType, ActionType.exercise);
    });

    test('reads several events in order, skipping those without a name', () {
      final drafts = _parse('''
{"name": "Marathon", "month": 3, "day": 15},
{"name": " "},
"not an event",
{"name": "Dentist"}''');
      expect(drafts.map((d) => d.name), ['Marathon', 'Dentist']);
      expect(drafts.first.hasDate, isTrue);
      expect(drafts.last.hasDate, isFalse);
    });

    test('no events is an empty list', () {
      expect(_parse(''), isEmpty);
    });

    test('a date that does not exist counts as no date', () {
      for (final date in [
        '"month": 2, "day": 30, "year": 2027',
        '"month": 2, "day": 29, "year": 2027',
        '"month": 13, "day": 1, "year": null',
        '"month": null, "day": null, "year": 2027',
      ]) {
        final d = _parse('{"name": "X", $date}').single;
        expect(d.hasDate, isFalse, reason: date);
        expect(d.year, isNull, reason: date);
      }
    });

    test('Feb 29 of an annual event exists', () {
      final d =
          _parse('{"name": "X", "month": 2, "day": 29, "year": null}').single;
      expect((d.month, d.day, d.year), (2, 29, null));
    });

    test('a slot replaces the duration, bad values are dropped', () {
      final d = _parse('''
{"name": "X", "slot": "morning", "duration_minutes": 60, "prep_days": -2,
 "min_activation": "huge",
 "post_actions": [{"description": ""}, {"description": "Y", "deadline_hours": -1}]}''')
          .single;
      expect(d.slot, EventSlot.morning);
      expect(d.durationMinutes, isNull);
      expect(d.prepDays, 0);
      expect(d.minActivation, isNull);
      expect(d.postActions.single.description, 'Y');
      expect(d.postActions.single.deadlineHours, 24);
    });

    test('an answer that is not the expected JSON is a parse error', () {
      for (final raw in ['sorry', '[]', '{"name": "X"}']) {
        expect(() => AiService.parseEventDrafts(raw),
            throwsA(isA<AiParseException>()),
            reason: raw);
      }
    });
  });

  group('event form', () {
    Future<void> pump(WidgetTester tester, Widget form) async {
      tester.view.physicalSize = const Size(1200, 4200);
      addTearDown(tester.view.resetPhysicalSize);
      // The form is pushed, so closing it leaves the page behind it.
      await tester.pumpWidget(MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => Navigator.push(
                  context, MaterialPageRoute(builder: (_) => form)),
              child: const Text('open form'),
            ),
          ),
        ),
      ));
      await tester.tap(find.text('open form'));
      await tester.pumpAndSettle();
    }

    Future<void> describe(WidgetTester tester, String text) async {
      await tester.enterText(find.byKey(const Key('eventAiText')), text);
      await tester.pump();
      await tester.tap(find.byKey(const Key('eventAiFill')));
      await tester.pumpAndSettle();
    }

    Widget form(_FakeEventDao dao, List<EventDraft> drafts, [_FakeAi? ai]) =>
        EventFormScreen(
          annualEventDao: dao,
          aiService: ai ?? _FakeAi(drafts),
          userConfigDao: _FakeConfigDao(),
        );

    const marathon = EventDraft(
      name: 'Marathon',
      month: 3,
      day: 15,
      year: 2027,
      slot: EventSlot.morning,
      prepDays: 30,
      notes: 'Valencia',
      minActivation: ActivationLevel.intense,
      postActions: [PostEventAction(eventId: 0, description: 'Stretch')],
    );
    const birthday = EventDraft(name: 'Birthday', month: 6, day: 2);
    const dentist = EventDraft(name: 'Dentist', durationMinutes: 45);

    testWidgets('a new event starts with only the text box', (tester) async {
      await pump(tester, form(_FakeEventDao(), []));
      expect(find.byKey(const Key('eventAiText')), findsOneWidget);
      expect(find.byKey(const Key('eventManualButton')), findsOneWidget);
      expect(find.byType(TextFormField), findsNothing);
      // Nothing to read yet.
      expect(
          tester
              .widget<FilledButton>(find.byKey(const Key('eventAiFill')))
              .onPressed,
          isNull);
    });

    testWidgets(
        'the manual button opens the form, and back again keeps the text',
        (tester) async {
      final dao = _FakeEventDao();
      await pump(tester, form(dao, []));
      await tester.enterText(find.byKey(const Key('eventAiText')), 'Dentist');
      await tester.pump();

      await tester.tap(find.byKey(const Key('eventManualButton')));
      await tester.pump();
      expect(find.byKey(const Key('eventAiText')), findsNothing);

      await tester.tap(find.byKey(const Key('eventAiButton')));
      await tester.pump();
      expect(find.widgetWithText(TextField, 'Dentist'), findsOneWidget);

      await tester.tap(find.byKey(const Key('eventManualButton')));
      await tester.pump();
      await tester.enterText(find.byType(TextFormField).first, 'Birthday');
      await tester.tap(find.widgetWithText(FilledButton, 'Save'));
      await tester.pumpAndSettle();
      expect(dao.saved.single.name, 'Birthday');
    });

    testWidgets('one event is added from the text alone', (tester) async {
      final ai = _FakeAi([marathon]);
      final dao = _FakeEventDao();
      await pump(tester, form(dao, [], ai));

      await describe(tester, 'Marathon on 15 March');

      expect(ai.text, 'Marathon on 15 March');
      expect(find.text('Add this event?'), findsOneWidget);
      expect(find.textContaining('March 15, 2027'), findsOneWidget);
      // Nothing is saved until the user says so.
      expect(dao.saved, isEmpty);

      await tester.tap(find.byKey(const Key('eventDraftsAdd')));
      await tester.pumpAndSettle();

      final e = dao.saved.single;
      expect(e.name, 'Marathon');
      expect((e.month, e.day, e.year), (3, 15, 2027));
      expect(e.slot, EventSlot.morning);
      expect(e.durationMinutes, isNull);
      expect(e.prepDays, 30);
      expect(e.notes, 'Valencia');
      expect(e.minActivation, ActivationLevel.intense);
      expect(e.postActions.single.description, 'Stretch');
      expect(find.text('Events added: 1'), findsOneWidget);
      expect(find.text('open form'), findsOneWidget);
    });

    testWidgets('Edit opens the form filled in, and Save stores it',
        (tester) async {
      final dao = _FakeEventDao();
      await pump(tester, form(dao, [marathon]));
      await describe(tester, 'Marathon on 15 March');

      await tester.tap(find.byKey(const Key('eventDraftEdit')));
      await tester.pumpAndSettle();

      expect(find.text('Filled in. Check it and save.'), findsOneWidget);
      expect(find.text('March 15, 2027'), findsOneWidget);
      // The dropdowns show what the AI chose, not their first value.
      expect(find.text('All morning'), findsWidgets);
      expect(find.text('Stretch'), findsOneWidget);
      expect(dao.saved, isEmpty);

      await tester.tap(find.widgetWithText(FilledButton, 'Save'));
      await tester.pumpAndSettle();
      expect(dao.saved.single.name, 'Marathon');
      expect(dao.saved.single.slot, EventSlot.morning);
    });

    testWidgets('one event without a date needs one, or can go to the form',
        (tester) async {
      final dao = _FakeEventDao();
      await pump(tester, form(dao, [dentist]));
      await describe(tester, 'Dentist');

      expect(find.textContaining('Choose a date'), findsOneWidget);
      expect(
          tester
              .widget<FilledButton>(find.byKey(const Key('eventDraftsAdd')))
              .onPressed,
          isNull);

      await tester.tap(find.byKey(const Key('eventDraftEdit')));
      await tester.pumpAndSettle();
      expect(
          find.text('Filled in, but there was no date: choose one and save.'),
          findsOneWidget);
      expect(find.widgetWithText(TextFormField, 'Dentist'), findsOneWidget);
    });

    testWidgets('no event says so and fills nothing', (tester) async {
      await pump(tester, form(_FakeEventDao(), []));
      await describe(tester, 'hello');
      expect(
          find.text(
              "Couldn't find an event there. Try with a name and a date."),
          findsOneWidget);
    });

    testWidgets('several events are added together and the form closes',
        (tester) async {
      final dao = _FakeEventDao();
      await pump(tester, form(dao, [marathon, birthday]));
      await describe(tester, 'Marathon on 15 March, birthday on 2 June');

      expect(find.text('Add these events?'), findsOneWidget);
      // Edit is for a single event.
      expect(find.byKey(const Key('eventDraftEdit')), findsNothing);
      expect(dao.saved, isEmpty);

      await tester.tap(find.byKey(const Key('eventDraftsAdd')));
      await tester.pumpAndSettle();

      expect(dao.saved.map((e) => e.name), ['Marathon', 'Birthday']);
      expect(dao.saved.first.postActions.single.description, 'Stretch');
      // Annual stays annual.
      expect(dao.saved.last.year, isNull);
      expect(find.text('Events added: 2'), findsOneWidget);
      expect(find.text('open form'), findsOneWidget);
    });

    testWidgets('an unticked event is not added', (tester) async {
      final dao = _FakeEventDao();
      await pump(tester, form(dao, [marathon, birthday]));
      await describe(tester, 'both');
      await tester.tap(find.byKey(const Key('eventDraft_0')));
      await tester.pump();
      await tester.tap(find.byKey(const Key('eventDraftsAdd')));
      await tester.pumpAndSettle();
      expect(dao.saved.map((e) => e.name), ['Birthday']);
    });

    testWidgets('an event without a date needs one before it can be added',
        (tester) async {
      final dao = _FakeEventDao();
      await pump(tester, form(dao, [birthday, dentist]));
      await describe(tester, 'both');
      expect(find.textContaining('Choose a date'), findsOneWidget);

      // Tapping its row asks for the date instead of ticking it.
      await tester.tap(find.byKey(const Key('eventDraft_1')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Choose a date'), findsNothing);

      await tester.tap(find.byKey(const Key('eventDraftsAdd')));
      await tester.pumpAndSettle();

      final now = DateTime.now();
      final e = dao.saved.last;
      expect(e.name, 'Dentist');
      expect((e.month, e.day, e.year), (now.month, now.day, now.year));
      expect(e.durationMinutes, 45);
    });

    testWidgets('leaving the date unchosen skips that event', (tester) async {
      final dao = _FakeEventDao();
      await pump(tester, form(dao, [birthday, dentist]));
      await describe(tester, 'both');
      await tester.tap(find.byKey(const Key('eventDraftsAdd')));
      await tester.pumpAndSettle();
      expect(dao.saved.map((e) => e.name), ['Birthday']);
    });

    testWidgets('cancelling the list saves nothing and keeps the text',
        (tester) async {
      final dao = _FakeEventDao();
      await pump(tester, form(dao, [marathon, birthday]));
      await describe(tester, 'both');
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(dao.saved, isEmpty);
      expect(find.widgetWithText(TextField, 'both'), findsOneWidget);
    });

    testWidgets('a failed save says how many were added and keeps the page',
        (tester) async {
      final dao = _FakeEventDao()..failOn = 1;
      await pump(tester, form(dao, [marathon, birthday]));
      await describe(tester, 'both');
      await tester.tap(find.byKey(const Key('eventDraftsAdd')));
      await tester.pumpAndSettle();
      expect(dao.saved.map((e) => e.name), ['Marathon']);
      expect(find.textContaining('Events added: 1'), findsOneWidget);
      expect(find.byKey(const Key('eventAiText')), findsOneWidget);
    });

    testWidgets('editing an event goes straight to the form', (tester) async {
      await pump(
          tester,
          EventFormScreen(
              annualEventDao: _FakeEventDao(),
              event: const AnnualEvent(name: 'X', month: 1, day: 1)));
      expect(find.byKey(const Key('eventAiButton')), findsNothing);
      expect(find.byKey(const Key('eventAiText')), findsNothing);
      expect(find.widgetWithText(TextFormField, 'X'), findsOneWidget);
    });
  });
}
