import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../models/models.dart';
import 'auth_service.dart';
import 'billing_service.dart';
import 'server_status.dart';

/// One metric of the demo: what one rep is and how many until the deadline.
class DemoMetric {
  final String name;
  final String action;
  final String unit;
  final int target;
  final int minutesPerRep;
  const DemoMetric(
      this.name, this.action, this.unit, this.target, this.minutesPerRep);
}

class DemoStep {
  final String title;
  final DateTime until;
  final String detail;
  const DemoStep(this.title, this.until, this.detail);
}

/// What the free demo answers (`POST /api/ai/demo`, `server/src/ai.js`):
/// the objective the user wrote, made concrete, with its metrics and steps.
/// (Answers saved before may also hold a summary, weeks and events; they
/// aren't shown.)
class ObjectiveDemo {
  final Map<String, dynamic> json;
  ObjectiveDemo(this.json);

  Map<String, dynamic> get _objective =>
      (json['objective'] as Map?)?.cast<String, dynamic>() ?? const {};
  List<Map<String, dynamic>> _list(String key) => [
        for (final e in (json[key] as List? ?? const []))
          if (e is Map) e.cast<String, dynamic>(),
      ];
  static String _s(Object? v) => v is String ? v : '';
  static DateTime _date(Object? v) =>
      DateTime.tryParse(_s(v)) ?? DateTime.now().add(const Duration(days: 90));

  String get name => _s(_objective['name']);
  DateTime get deadline => _date(_objective['deadline']);
  String get unit => _s(_objective['unit']);
  double get goal => (_objective['goal'] as num?)?.toDouble() ?? 1;
  String get summary => _s(json['summary']);

  List<DemoMetric> get metrics => [
        for (final m in _list('metrics'))
          DemoMetric(
              _s(m['name']),
              _s(m['action']),
              _s(m['unit']),
              (m['target'] as num?)?.round() ?? 1,
              (m['minutesPerRep'] as num?)?.round() ?? 30),
      ];
  List<DemoStep> get steps => [
        for (final s in _list('steps'))
          DemoStep(_s(s['title']), _date(s['until']), _s(s['detail'])),
      ];

  /// Minutes a week the metrics need, spread evenly from [now] to the
  /// deadline (at least one week).
  int minutesPerWeek(DateTime now) {
    final total = metrics.fold(0, (s, m) => s + m.target * m.minutesPerRep);
    final days = DateTime(deadline.year, deadline.month, deadline.day)
        .difference(DateTime(now.year, now.month, now.day))
        .inDays;
    return (total * 7 / (days < 7 ? 7 : days)).ceil();
  }

  /// The objective, ready for the objective form (not saved): its metrics
  /// all end on the objective's deadline.
  Objective toObjective() {
    final now = DateTime.now();
    return Objective(
      name: name,
      description: summary,
      unit: unit.isEmpty ? '-' : unit,
      goal: goal,
      deadline: deadline,
      metrics: [
        for (final m in metrics)
          Metric(
            ObjectiveId: 0,
            name: m.name,
            unit: m.unit,
            actionDescription: m.action,
            target: m.target.toDouble(),
            startDate: now,
            deadline: deadline,
            timePerAction: m.minutesPerRep.toDouble(),
          ),
      ],
    );
  }
}

/// [unavailable]: the server has no AI set up (503); [busy]: the AI
/// provider's rate limit (429). Neither is about what the user wrote.
enum DemoError { used, signedOut, network, unavailable, busy, failed }

class DemoException implements Exception {
  final DemoError error;
  const DemoException(this.error);
  @override
  String toString() => 'DemoException(${error.name})';
}

/// The one free DuaStella AI call each account gets, in the introduction.
/// The answer is kept on the device, so the introduction seen again shows it
/// and the Objetivos step can offer it as a starter.
class ObjectiveDemoService {
  static const _resultKey = 'objective_demo_result';
  static const _usedKey = 'objective_demo_used';

  static final ObjectiveDemoService instance = ObjectiveDemoService();

  final http.Client _client;
  final AuthService _auth;
  ObjectiveDemoService({http.Client? client, AuthService? auth})
      : _client = client ?? http.Client(),
        _auth = auth ?? AuthService.instance;

  /// Asks the server for the demo of [objective], in [language].
  Future<ObjectiveDemo> run(String objective, String language) async {
    final headers = await _auth.authHeaders();
    if (headers.isEmpty) throw const DemoException(DemoError.signedOut);
    final base = await BillingService.instance.getBaseUrl();
    final http.Response res;
    try {
      res = await ServerStatus.instance.track(_client
          .post(
            Uri.parse('$base/api/ai/demo'),
            headers: {'Content-Type': 'application/json', ...headers},
            body: jsonEncode({'objective': objective, 'language': language}),
          )
          .timeout(const Duration(seconds: 90)));
    } catch (e) {
      debugPrint('ObjectiveDemoService.run failed: $e');
      throw const DemoException(DemoError.network);
    }
    if (res.statusCode == 401) throw const DemoException(DemoError.signedOut);
    if (res.statusCode == 409) {
      await _markUsed();
      throw const DemoException(DemoError.used);
    }
    if (res.statusCode == 503) {
      throw const DemoException(DemoError.unavailable);
    }
    if (res.statusCode == 429) throw const DemoException(DemoError.busy);
    final body = res.statusCode == 200 ? _decode(res.body) : null;
    final demo = body?['demo'];
    if (demo is! Map) throw const DemoException(DemoError.failed);
    final result = ObjectiveDemo(demo.cast<String, dynamic>());
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_resultKey, jsonEncode(result.json));
      await prefs.setBool(_usedKey, true);
    } catch (e) {
      debugPrint('ObjectiveDemoService.run save failed: $e');
    }
    return result;
  }

  /// The demo answered on this device, if any.
  Future<ObjectiveDemo?> saved() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_resultKey);
      final map = raw == null ? null : _decode(raw);
      return map == null ? null : ObjectiveDemo(map);
    } catch (e) {
      debugPrint('ObjectiveDemoService.saved failed: $e');
      return null;
    }
  }

  /// Whether this device knows the free call was used (answered here, or
  /// the server said so).
  Future<bool> used() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getBool(_usedKey) ?? false;
    } catch (_) {
      return false;
    }
  }

  Future<void> _markUsed() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_usedKey, true);
    } catch (_) {}
  }

  static Map<String, dynamic>? _decode(String raw) {
    try {
      final v = jsonDecode(raw);
      return v is Map ? v.cast<String, dynamic>() : null;
    } catch (_) {
      return null;
    }
  }
}
