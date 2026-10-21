import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import 'billing_service.dart';

/// Whether our server (`server/`) answered the last time the app called it.
/// Every request to it goes through [track]: an answer of any status code
/// means it was reachable, a thrown error (no network, DNS, TLS, timeout)
/// means it wasn't. [offline] drives the "offline" badge in `HomeScreen`;
/// the app keeps working from the local database and cached values either
/// way.
class ServerStatus {
  static final ServerStatus instance = ServerStatus();

  final http.Client _client;
  ServerStatus({http.Client? client}) : _client = client ?? http.Client();

  /// True while the last server call failed to get an answer.
  final ValueNotifier<bool> offline = ValueNotifier(false);

  /// When the last failed call happened, or null.
  DateTime? lastFailure;

  bool _checking = false;

  /// Awaits [request] and records whether it reached the server. Errors are
  /// rethrown unchanged, so callers keep their own handling.
  Future<T> track<T>(Future<T> request) async {
    try {
      final result = await request;
      offline.value = false;
      return result;
    } catch (_) {
      lastFailure = DateTime.now();
      offline.value = true;
      rethrow;
    }
  }

  /// Asks `GET /api/health` whether the server is reachable again (the
  /// badge's retry, and the app coming back to the foreground). Never
  /// throws; returns true when it answered.
  Future<bool> recheck() async {
    if (_checking) return !offline.value;
    _checking = true;
    try {
      final base = await BillingService.instance.getBaseUrl();
      await track(_client
          .get(Uri.parse('$base/api/health'))
          .timeout(const Duration(seconds: 10)));
      return true;
    } catch (e) {
      debugPrint('ServerStatus.recheck failed: $e');
      return false;
    } finally {
      _checking = false;
    }
  }
}
