import 'package:ai_calendar/services/event_suggestion_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('filters allow only days in the period and on the chosen weekdays', () {
    final f = EventSearchFilters(
      from: DateTime(2026, 11, 1),
      to: DateTime(2026, 11, 30),
      weekdays: {6, 7},
    );
    expect(f.allows(DateTime(2026, 11, 7)), isTrue); // Saturday
    expect(f.allows(DateTime(2026, 11, 9)), isFalse); // Monday
    expect(f.allows(DateTime(2026, 12, 5)), isFalse); // after the period
    expect(f.copyWith(weekdays: {}).allows(DateTime(2026, 11, 9)), isTrue);
  });

  test('filters are saved and a period already over starts today', () async {
    final service = EventSuggestionService(geocoder: (_) async => null);
    await service.saveFilters(EventSearchFilters(
      from: DateTime(2026, 1, 1),
      to: DateTime(2026, 1, 10),
      weekdays: {6},
      radiusKm: 25,
      objectives: {'Chess'},
    ));
    final f = await service.getFilters(now: DateTime(2026, 10, 27, 15));
    expect(f.from, DateTime(2026, 10, 27));
    expect(f.to.isAfter(f.from), isTrue);
    expect(f.weekdays, {6});
    expect(f.radiusKm, 25);
    expect(f.objectives, {'Chess'});
  });

  test('time, address and position survive the cache', () {
    final e = SuggestedEvent.tryParse({
      'name': 'Chess open',
      'date': '2026-11-07',
      'time': '09:30',
      'place': 'Club, Madrid',
      'address': 'Calle Mayor 1, Madrid',
      'url': 'https://example.com',
      'lat': 40.4,
      'lng': -3.7,
    })!;
    final again = SuggestedEvent.tryParse(e.toJson())!;
    expect(again.time, '09:30');
    expect(again.address, 'Calle Mayor 1, Madrid');
    expect(again.lat, 40.4);
    expect(again.lng, -3.7);
    expect(again.isOnline, isFalse);
  });

  test('geocode places venues by address, once each, and skips online ones',
      () async {
    final asked = <String>[];
    final service = EventSuggestionService(geocoder: (q) async {
      asked.add(q);
      return q.contains('Mayor') ? (lat: 40.4, lng: -3.7) : null;
    });
    SuggestedEvent event(String name, String place, [String? address]) =>
        SuggestedEvent(
            name: name,
            date: DateTime(2026, 11, 7),
            place: place,
            address: address,
            url: 'https://example.com/$name');
    final placed = await service.geocode([
      event('a', 'Club', 'Calle Mayor 1'),
      event('b', 'Club', 'Calle Mayor 1'),
      event('c', 'Online'),
      event('d', 'Nowhere hall'),
    ]);
    expect(asked, ['Calle Mayor 1', 'Nowhere hall']);
    expect(placed[0].hasPosition, isTrue);
    expect(placed[1].hasPosition, isTrue);
    expect(placed[2].hasPosition, isFalse);
    expect(placed[3].hasPosition, isFalse);
    // The positions are kept for next time.
    expect((await service.getCached())[0].lat, 40.4);
  });
}
