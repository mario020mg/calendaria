import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../models/models.dart';
import 'billing_service.dart';
import 'server_status.dart';

/// One real event the server found with the AI's web search
/// (`POST /api/events/suggest`). [date] is a full date, year included.
class SuggestedEvent {
  final String name;
  final DateTime date;
  final String place;
  final String url;
  final String? objective;
  const SuggestedEvent({
    required this.name,
    required this.date,
    required this.place,
    required this.url,
    this.objective,
  });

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
    return SuggestedEvent(
      name: name.trim(),
      date: DateTime(date.year, date.month, date.day),
      place: place is String ? place : '',
      url: url,
      objective: objective is String && objective.isNotEmpty ? objective : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'date': '${date.year.toString().padLeft(4, '0')}-'
            '${date.month.toString().padLeft(2, '0')}-'
            '${date.day.toString().padLeft(2, '0')}',
        'place': place,
        'url': url,
        if (objective != null) 'objective': objective,
      };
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
  EventSuggestionService({http.Client? client, BillingService? billing})
      : _client = client ?? http.Client(),
        _billing = billing ?? BillingService.instance;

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
  /// date. [language] is the app's two-letter language code.
  /// Throws [EventSuggestionException] when the server refuses or fails.
  Future<List<SuggestedEvent>> search({
    required List<Objective> objectives,
    String? language,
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
