import 'package:ai_calendar/db/app_database.dart';
import 'package:ai_calendar/db/daos/annual_event_dao.dart';
import 'package:ai_calendar/db/daos/day_plan_dao.dart';
import 'package:ai_calendar/db/daos/objective_dao.dart';
import 'package:ai_calendar/db/daos/user_config_dao.dart';
import 'package:ai_calendar/l10n/app_localizations.dart';
import 'package:ai_calendar/models/models.dart';
import 'package:ai_calendar/screens/upcoming_months_screen.dart';
import 'package:ai_calendar/services/month_planner.dart';
import 'package:ai_calendar/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class _Plans extends DayPlanDao {
  _Plans() : super(AppDatabase.instance);
  @override
  Future<Set<DateTime>> getPlanDatesBetween(DateTime from, DateTime to) async =>
      {};
}

class _Events extends AnnualEventDao {
  _Events() : super(AppDatabase.instance);
  @override
  Future<List<AnnualEvent>> getEvents() async => const [];
}

class _Objectives extends ObjectiveDao {
  _Objectives() : super(AppDatabase.instance);
  @override
  Future<List<Objective>> getObjectives() async => const [];
}

void main() {
  testWidgets('every coming month has its own "Generate month" button',
      (tester) async {
    final plans = _Plans();
    final events = _Events();
    final objectives = _Objectives();
    final configs = UserConfigDao(AppDatabase.instance);
    await tester.binding.setSurfaceSize(const Size(400, 4000));
    await tester.pumpWidget(MaterialApp(
      // The app's own theme: its full-width buttons once hid this one.
      theme: aiCalendarTheme(),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('es'),
      home: UpcomingMonthsScreen(
        today: DateTime(2026, 10, 30),
        dayPlanDao: plans,
        annualEventDao: events,
        objectiveDao: objectives,
        userConfigDao: configs,
        monthPlanner: MonthPlanner(
          dayPlanDao: plans,
          userConfigDao: configs,
          annualEventDao: events,
          objectiveDao: objectives,
        ),
      ),
    ));
    await tester.pumpAndSettle();

    expect(find.text('Octubre de 2026'), findsOneWidget);
    expect(find.text('Noviembre de 2026'), findsOneWidget);
    expect(find.text('Diciembre de 2026'), findsOneWidget);
    expect(find.text('Generar mes'), findsNWidgets(3));
    expect(tester.takeException(), isNull);
    expect(tester.getSize(find.byType(FilledButton).first).width,
        greaterThan(0));
  });
}
