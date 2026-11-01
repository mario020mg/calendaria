// Usable hours that run past midnight (09:00–01:00): the hour after
// midnight belongs to the day that began at 09:00.
import 'package:ai_calendar/models/models.dart';
import 'package:ai_calendar/screens/settings_screen.dart'
    show validateUsableWindow;
import 'package:ai_calendar/services/ai_service.dart';
import 'package:ai_calendar/services/calendar_engine/ai_context_builder.dart';
import 'package:ai_calendar/services/calendar_engine/time_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TimeOfDay t(int h, [int m = 0]) => TimeOfDay(hour: h, minute: m);
  final night = UserConfig(
    wakeTime: t(9),
    bedTime: t(1, 30),
    usableStart: t(9),
    usableEnd: t(1),
  );

  tearDown(() => TimeUtils.useConfig(const UserConfig()));

  group('settings', () {
    test('09:00–01:00 fits a bedtime of 01:30', () {
      expect(validateUsableWindow(t(9), t(1), t(9), t(1, 30)), isNull);
    });
    test('but not a bedtime at midnight', () {
      expect(validateUsableWindow(t(9), t(1), t(9), t(0)), isNotNull);
    });
    test('an empty window is still refused', () {
      expect(validateUsableWindow(t(9), t(9), t(8), t(23)), isNotNull);
    });
  });

  group('time rule', () {
    test('the day is 16 hours, the hour after midnight at its end', () {
      TimeUtils.useConfig(night);
      expect(TimeUtils.usableMinutes(night), 16 * 60);
      expect(TimeUtils.planMinute(t(0, 30)), 24 * 60 + 30);
      expect(TimeUtils.planMinute(t(1)), 25 * 60);
      expect(TimeUtils.planMinute(t(1, 30)), 90); // after it: morning
      expect(TimeUtils.planMinute(t(23)), 23 * 60);
    });

    test('until 01:00 today is still the day before', () {
      TimeUtils.useConfig(night);
      expect(TimeUtils.planDay(DateTime(2030, 1, 8, 0, 40)),
          DateTime(2030, 1, 7));
      expect(TimeUtils.planDay(DateTime(2030, 1, 8, 1, 1)),
          DateTime(2030, 1, 8));
      expect(TimeUtils.momentOn(DateTime(2030, 1, 7), t(0, 30)),
          DateTime(2030, 1, 8, 0, 30));
    });

    test('the evening slot runs to 01:00', () {
      final (from, to) = TimeUtils.slotRange(EventSlot.evening, night)!;
      expect(from.format(), '20:00');
      expect(to.format(), '01:00');
      expect(to.totalMinutes - from.totalMinutes, 5 * 60);
    });

    test('any end works: until 02:00, 01:30 is still the day before', () {
      final late = UserConfig(
        wakeTime: t(10),
        bedTime: t(2, 30),
        usableStart: t(10),
        usableEnd: t(2),
      );
      expect(validateUsableWindow(t(10), t(2), t(10), t(2, 30)), isNull);
      TimeUtils.useConfig(late);
      expect(TimeUtils.usableMinutes(late), 16 * 60);
      expect(TimeUtils.planMinute(t(1, 30)), 25 * 60 + 30);
      expect(TimeUtils.planMinute(t(2)), 26 * 60);
      expect(TimeUtils.planDay(DateTime(2030, 1, 8, 1, 50)),
          DateTime(2030, 1, 7));
      expect(TimeUtils.planDay(DateTime(2030, 1, 8, 2, 1)),
          DateTime(2030, 1, 8));
    });

    test('hours that end before midnight change nothing', () {
      TimeUtils.useConfig(const UserConfig());
      expect(TimeUtils.planMinute(t(0, 30)), 30);
      expect(TimeUtils.planDay(DateTime(2030, 1, 8, 0, 40)),
          DateTime(2030, 1, 8));
    });
  });

  group('planner', () {
    final day = DateTime(2030, 1, 7);
    // Far more reps than a day holds, so the plan fills it to the end.
    final goal = Objective(
      id: 1,
      name: 'Chess',
      unit: 'rating',
      goal: 1800,
      deadline: DateTime(2030, 2, 1),
      metrics: [
        Metric(
          id: 1,
          ObjectiveId: 1,
          name: 'Puzzles',
          unit: 'puzzles',
          actionDescription: 'Solve a puzzle',
          target: 5000,
          startDate: DateTime(2030, 1, 1),
          deadline: DateTime(2030, 2, 1),
          timePerAction: 10,
        ),
      ],
    );

    DayPlan plan(DateTime now) => AiService.buildLocalPlan(
          ctx: AiContextBuilder.buildContext(
            date: day,
            activation: ActivationLevel.normal,
            cfg: night,
            events: const [],
            objectives: [goal],
            now: now,
          ),
          cfg: night,
        );

    test('blocks go past midnight up to 01:00, after the evening ones', () {
      final blocks = plan(DateTime(2030, 1, 6, 12)).blocks;
      final starts = [for (final b in blocks) TimeUtils.planMinute(b.start)];
      expect(starts, [...starts]..sort());
      expect(starts.first, greaterThanOrEqualTo(9 * 60));
      // 19:30–00:30 (5 h at most), then 00:45 on: the last one starts
      // after midnight and comes last.
      expect(blocks.any((b) => b.end == t(0, 30)), isTrue);
      expect(blocks.last.start, t(0, 45));
      for (final b in blocks) {
        expect(TimeUtils.planMinute(b.end), lessThanOrEqualTo(25 * 60));
      }
    });

    test('at 00:20 it is still that day: only what is left of it', () {
      final blocks = plan(DateTime(2030, 1, 8, 0, 20)).blocks;
      expect(blocks, isNotEmpty);
      for (final b in blocks) {
        expect(TimeUtils.planMinute(b.start),
            greaterThanOrEqualTo(24 * 60 + 20));
      }
    });
  });
}
