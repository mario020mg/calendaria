import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:geocoding/geocoding.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../models/models.dart';
import 'billing_service.dart';
import 'server_status.dart';

/// One real event the server found with the AI's web search
/// (`POST /api/events/suggest`). [date] is a full date, year included.
/// [time] ("HH:MM") and [address] come when the search found them; [lat] and
/// [lng] are where the phone's geocoder put it ([EventSuggestionService.geocode]).
class SuggestedEvent {
  final String name;
  final DateTime date;
  final String? time;
  final String place;
  final String? address;
  final String url;
  final String? objective;
  final double? lat;
  final double? lng;
  const SuggestedEvent({
    required this.name,
    required this.date,
    this.time,
    required this.place,
    this.address,
    required this.url,
    this.objective,
    this.lat,
    this.lng,
  });

  /// True for an event held online (no venue to put on the map).
  bool get isOnline {
    final p = place.trim().toLowerCase();
    return p.isEmpty || p == 'online' || p.startsWith('online ');
  }

  bool get hasPosition => lat != null && lng != null;

  SuggestedEvent withPosition(double lat, double lng) => SuggestedEvent(
        name: name,
        date: date,
        time: time,
        place: place,
        address: address,
        url: url,
        objective: objective,
        lat: lat,
        lng: lng,
      );

  /// Returns null for an entry without a name, a valid date or a url.
  static SuggestedEvent? tryParse(Object? json) {
    if (json is! Map) return null;
    final name = json['name'];
    final date =
        json['date'] is String ? DateTime.tryParse(json['date']) : null;
    final url = json['url'];
    if (name is! String || name.trim().isEmpty) return null;
    if (date == null || url is! String || url.isEmpty) return null;
    final place = json['place'];
    final objective = json['objective'];
    final time = json['time'];
    final address = json['address'];
    final lat = json['lat'];
    final lng = json['lng'];
    return SuggestedEvent(
      name: name.trim(),
      date: DateTime(date.year, date.month, date.day),
      time: time is String && RegExp(r'^\d\d:\d\d$').hasMatch(time)
          ? time
          : null,
      place: place is String ? place : '',
      address: address is String && address.trim().isNotEmpty
          ? address.trim()
          : null,
      url: url,
      objective: objective is String && objective.isNotEmpty ? objective : null,
      lat: lat is num ? lat.toDouble() : null,
      lng: lng is num ? lng.toDouble() : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'date': _isoDate(date),
        if (time != null) 'time': time,
        'place': place,
        if (address != null) 'address': address,
        'url': url,
        if (objective != null) 'objective': objective,
        if (lat != null) 'lat': lat,
        if (lng != null) 'lng': lng,
      };
}

String _isoDate(DateTime d) => '${d.year.toString().padLeft(4, '0')}-'
    '${d.month.toString().padLeft(2, '0')}-'
    '${d.day.toString().padLeft(2, '0')}';

/// What the event finder searches for: a period, the weekdays in it
/// (1 = Monday … 7 = Sunday; empty = any day), how far from the city, and
/// the goals ([objectives] by name; empty = all of them).
class EventSearchFilters {
  final DateTime from;
  final DateTime to;
  final Set<int> weekdays;
  final int? radiusKm;
  final Set<String> objectives;
  const EventSearchFilters({
    required this.from,
    required this.to,
    this.weekdays = const {},
    this.radiusKm,
    this.objectives = const {},
  });

  /// The next 30 days, any day, any distance, every goal.
  factory EventSearchFilters.initial({DateTime? now}) {
    final n = now ?? DateTime.now();
    final today = DateTime(n.year, n.month, n.day);
    return EventSearchFilters(
        from: today, to: today.add(const Duration(days: 30)));
  }

  EventSearchFilters copyWith({
    DateTime? from,
    DateTime? to,
    Set<int>? weekdays,
    int? Function()? radiusKm,
    Set<String>? objectives,
  }) =>
      EventSearchFilters(
        from: from ?? this.from,
        to: to ?? this.to,
        weekdays: weekdays ?? this.weekdays,
        radiusKm: radiusKm != null ? radiusKm() : this.radiusKm,
        objectives: objectives ?? this.objectives,
      );

  /// True for a day inside the period and on one of the chosen weekdays.
  bool allows(DateTime day) {
    final d = DateTime(day.year, day.month, day.day);
    if (d.isBefore(from) || d.isAfter(to)) return false;
    return weekdays.isEmpty || weekdays.contains(d.weekday);
  }

  Map<String, dynamic> toJson() => {
        'from': _isoDate(from),
        'to': _isoDate(to),
        'weekdays': weekdays.toList()..sort(),
        if (radiusKm != null) 'radiusKm': radiusKm,
        'objectives': objectives.toList(),
      };

  /// Null when [json] isn't a saved filter set.
  static EventSearchFilters? tryParse(Object? json) {
    if (json is! Map) return null;
    final from = DateTime.tryParse('${json['from']}');
    final to = DateTime.tryParse('${json['to']}');
    if (from == null || to == null) return null;
    final weekdays = json['weekdays'];
    final objectives = json['objectives'];
    final radius = json['radiusKm'];
    return EventSearchFilters(
      from: from,
      to: to,
      weekdays: weekdays is List
          ? {
              for (final d in weekdays)
                if (d is int && d >= 1 && d <= 7) d
            }
          : const {},
      radiusKm: radius is int ? radius : null,
      objectives: objectives is List
          ? {
              for (final o in objectives)
                if (o is String) o
            }
          : const {},
    );
  }
}

/// Asks the Calendaria Duastella server for real events related to the user's
/// objectives and keeps the last results in `shared_preferences`.
///
/// Uses the same server URL and signed-in session as [BillingService],
/// since the server only lets Premium accounts search. A search runs when the
/// user presses "search now" or, on its own, when the last one is
/// [searchInterval] or more old ([isSearchDue]).
class EventSuggestionService {
  static const searchInterval = Duration(days: 7);

  static const _lastSearchKey = 'event_suggestions_last_search';
  static const _cacheKey = 'event_suggestions_cache';
  static const _filtersKey = 'event_finder_filters';
  static const _cityPositionKey = 'event_finder_city_position';

  /// The event finder's last filters; [EventSearchFilters.initial] the
  /// first time, and a period already over moves to start today.
  Future<EventSearchFilters> getFilters({DateTime? now}) async {
    final prefs = await SharedPreferences.getInstance();
    final initial = EventSearchFilters.initial(now: now);
    EventSearchFilters? saved;
    try {
      saved = EventSearchFilters.tryParse(
          jsonDecode(prefs.getString(_filtersKey) ?? 'null'));
    } catch (_) {}
    if (saved == null) return initial;
    if (saved.to.isBefore(initial.from)) {
      return saved.copyWith(from: initial.from, to: initial.to);
    }
    return saved.from.isBefore(initial.from)
        ? saved.copyWith(from: initial.from)
        : saved;
  }

  Future<void> saveFilters(EventSearchFilters filters) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_filtersKey, jsonEncode(filters.toJson()));
  }

  /// Where to look ([cityKey], [onlineOnlyKey]) as saved, for the finder.
  Future<({String city, bool onlineOnly})> getLocation() async {
    final prefs = await SharedPreferences.getInstance();
    return (
      city: (prefs.getString(cityKey) ?? '').trim(),
      onlineOnly: prefs.getBool(onlineOnlyKey) ?? false,
    );
  }

  /// The map position of the search city, found once by the phone's
  /// geocoder and kept with the city name; null when it can't be found.
  Future<({double lat, double lng})?> cityPosition(String city) async {
    if (city.trim().isEmpty) return null;
    final prefs = await SharedPreferences.getInstance();
    try {
      final saved = jsonDecode(prefs.getString(_cityPositionKey) ?? 'null');
      if (saved is Map && saved['city'] == city.trim()) {
        return (
          lat: (saved['lat'] as num).toDouble(),
          lng: (saved['lng'] as num).toDouble()
        );
      }
    } catch (_) {}
    final found = await _geocoder(city.trim());
    if (found == null) return null;
    await prefs.setString(_cityPositionKey,
        jsonEncode({'city': city.trim(), 'lat': found.lat, 'lng': found.lng}));
    return found;
  }

  /// Puts every venue of [events] on the map with the phone's own geocoder
  /// (free, nothing sent to our server): the address when there is one,
  /// else the place name. Online events and places it can't find stay
  /// without a position. Saves the result as the cached search.
  Future<List<SuggestedEvent>> geocode(List<SuggestedEvent> events) async {
    final memo = <String, ({double lat, double lng})?>{};
    final result = <SuggestedEvent>[];
    for (final e in events) {
      if (e.hasPosition || e.isOnline) {
        result.add(e);
        continue;
      }
      final query = (e.address ?? e.place).trim();
      final pos = memo.containsKey(query)
          ? memo[query]
          : memo[query] = await _geocoder(query);
      result.add(pos == null ? e : e.withPosition(pos.lat, pos.lng));
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
        _cacheKey, jsonEncode([for (final e in result) e.toJson()]));
    return result;
  }

  /// Where to search. Written by the Settings screen; with no city the
  /// search is limited to online events.
  static const cityKey = 'event_location_city';
  static const onlineOnlyKey = 'event_location_online_only';

  /// Set once the user has answered "where should we look?" (see
  /// [locationChosen]).
  static const _locationAskedKey = 'event_location_asked';

  /// Whether the user has said where to search: a city, "online only", or
  /// the first-search question answered. Until then searches wait, so none
  /// runs online-only by accident.
  Future<bool> locationChosen() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getBool(_locationAskedKey) ?? false) ||
        (prefs.getBool(onlineOnlyKey) ?? false) ||
        (prefs.getString(cityKey) ?? '').trim().isNotEmpty;
  }

  /// Saves the answer to the first-search question; Settings shows and
  /// edits the same values.
  Future<void> saveLocation(
      {required String city, required bool onlineOnly}) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(cityKey, city.trim());
    await prefs.setBool(onlineOnlyKey, onlineOnly);
    await prefs.setBool(_locationAskedKey, true);
  }

  static final EventSuggestionService instance = EventSuggestionService();

  final http.Client _client;
  final BillingService _billing;
  final Future<({double lat, double lng})?> Function(String query) _geocoder;
  EventSuggestionService({
    http.Client? client,
    BillingService? billing,
    Future<({double lat, double lng})?> Function(String query)? geocoder,
  })  : _client = client ?? http.Client(),
        _billing = billing ?? BillingService.instance,
        _geocoder = geocoder ?? _deviceGeocode;

  /// The phone's geocoder: the first match for [query], or null.
  static Future<({double lat, double lng})?> _deviceGeocode(
      String query) async {
    if (query.isEmpty) return null;
    try {
      final found = await locationFromAddress(query);
      if (found.isEmpty) return null;
      return (lat: found.first.latitude, lng: found.first.longitude);
    } catch (e) {
      debugPrint('EventSuggestionService geocode "$query" failed: $e');
      return null;
    }
  }

  /// When the last successful search finished, or null if none yet.
  Future<DateTime?> getLastSearch() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_lastSearchKey);
    return raw == null ? null : DateTime.tryParse(raw);
  }

  /// True when there was no search yet or the last one is 7+ days old.
  Future<bool> isSearchDue({DateTime? now}) async {
    final last = await getLastSearch();
    if (last == null) return true;
    return (now ?? DateTime.now()).difference(last) >= searchInterval;
  }

  /// The results of the last successful search (no network).
  Future<List<SuggestedEvent>> getCached() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_cacheKey);
    if (raw == null) return [];
    try {
      final list = jsonDecode(raw);
      if (list is! List) return [];
      return list
          .map(SuggestedEvent.tryParse)
          .whereType<SuggestedEvent>()
          .toList();
    } catch (_) {
      return [];
    }
  }

  /// Runs a search for [objectives] and stores the results and the search
  /// date. [language] is the app's two-letter language code; [filters]
  /// (the event finder's) narrow the period, weekdays and distance.
  /// Throws [EventSuggestionException] when the server refuses or fails.
  Future<List<SuggestedEvent>> search({
    required List<Objective> objectives,
    String? language,
    EventSearchFilters? filters,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final city = (prefs.getString(cityKey) ?? '').trim();
    final onlineOnly = (prefs.getBool(onlineOnlyKey) ?? false) || city.isEmpty;

    // Premium and the search quota belong to the signed-in account.
    final auth = await _billing.authHeaders();
    if (auth.isEmpty) {
      throw const EventSuggestionException(401, 'Sign in required');
    }
    final base = await _billing.getBaseUrl();
    final body = {
      // The server accepts at most 10 objectives.
      'objectives': [
        for (final o in objectives.take(10))
          {
            'title': o.name,
            if (o.description.trim().isNotEmpty) 'description': o.description,
          },
      ],
      'onlineOnly': onlineOnly,
      if (city.isNotEmpty) 'city': city,
      if (language != null && language.isNotEmpty) 'language': language,
      if (filters != null) ...{
        'from': _isoDate(filters.from),
        'to': _isoDate(filters.to),
        if (filters.weekdays.isNotEmpty)
          'weekdays': filters.weekdays.toList()..sort(),
        if (filters.radiusKm != null && !onlineOnly)
          'radiusKm': filters.radiusKm,
      },
    };

    final http.Response res;
    try {
      res = await ServerStatus.instance.track(_client
          .post(
            Uri.parse('$base/api/events/suggest'),
            headers: {'Content-Type': 'application/json', ...auth},
            body: jsonEncode(body),
          )
          // The server runs web searches and checks every link.
          .timeout(const Duration(minutes: 3)));
    } catch (e) {
      throw EventSuggestionException(0, '$e');
    }
    if (res.statusCode != 200) {
      throw EventSuggestionException(res.statusCode, _errorFrom(res));
    }

    final List<SuggestedEvent> events;
    try {
      final json = jsonDecode(res.body) as Map<String, dynamic>;
      final list = json['events'];
      events = list is List
          ? list
              .map(SuggestedEvent.tryParse)
              .whereType<SuggestedEvent>()
              .toList()
          : <SuggestedEvent>[];
    } catch (e) {
      throw EventSuggestionException(res.statusCode, 'Bad response: $e');
    }

    await prefs.setString(
        _cacheKey, jsonEncode([for (final e in events) e.toJson()]));
    await prefs.setString(_lastSearchKey, DateTime.now().toIso8601String());
    return events;
  }

  static String _errorFrom(http.Response res) {
    try {
      final body = jsonDecode(res.body);
      if (body is Map && body['error'] is String) return body['error'];
    } catch (_) {}
    return 'HTTP ${res.statusCode}';
  }
}

class EventSuggestionException implements Exception {
  /// HTTP status, or 0 when the server couldn't be reached.
  final int statusCode;
  final String message;
  const EventSuggestionException(this.statusCode, this.message);

  /// `429`: the Premium search quota for this period is used up.
  bool get isQuotaExceeded => statusCode == 429;

  /// `401`: signed out, or the session expired.
  bool get needsSignIn => statusCode == 401;

  @override
  String toString() => 'EventSuggestionException($statusCode): $message';
}
