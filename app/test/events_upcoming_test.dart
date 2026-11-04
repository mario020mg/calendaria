import 'package:ai_calendar/models/models.dart';
import 'package:ai_calendar/screens/events_screen.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final today = DateTime(2026, 11, 3, 15, 30);

  List<(DateTime, String)> upcoming(List<AnnualEvent> events) => [
        for (final (date, e) in upcomingEvents(events, today)) (date, e.name),
      ];

  test('a one-off event that already happened is not shown', () {
    expect(
      upcoming(const [
        AnnualEvent(name: 'Past race', month: 10, day: 12, year: 2026),
        AnnualEvent(name: 'Old exam', month: 12, day: 1, year: 2025),
        AnnualEvent(name: 'Next race', month: 3, day: 15, year: 2027),
      ]),
      [(DateTime(2027, 3, 15), 'Next race')],
    );
  });

  test("today's events are still shown", () {
    expect(
      upcoming(const [
        AnnualEvent(name: 'Dentist', month: 11, day: 3, year: 2026),
        AnnualEvent(name: 'Birthday', month: 11, day: 3),
      ]),
      [
        (DateTime(2026, 11, 3), 'Birthday'),
        (DateTime(2026, 11, 3), 'Dentist'),
      ],
    );
  });

  test('an annual event that already happened this year comes next year', () {
    expect(
      upcoming(const [
        AnnualEvent(name: 'Spring birthday', month: 3, day: 2),
        AnnualEvent(name: 'Early November', month: 11, day: 1),
        AnnualEvent(name: 'Christmas', month: 12, day: 25),
      ]),
      [
        (DateTime(2026, 12, 25), 'Christmas'),
        (DateTime(2027, 3, 2), 'Spring birthday'),
        (DateTime(2027, 11, 1), 'Early November'),
      ],
    );
  });

  test('an annual Feb 29 comes in the next leap year', () {
    expect(
      upcoming(const [AnnualEvent(name: 'Leap day', month: 2, day: 29)]),
      [(DateTime(2028, 2, 29), 'Leap day')],
    );
  });
}
