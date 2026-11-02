import 'dart:convert';

import 'package:http/http.dart' as http;

import 'billing_service.dart';
import 'server_status.dart';

/// What the "Send feedback / Report a problem" form sends.
enum FeedbackType { feedback, problem }

/// Sends a report from Settings to the server's `POST /api/feedback`, at
/// [BillingService.getBaseUrl] (`CALENDARIA_SERVER_URL`). Signing in is
/// optional: when signed in, the session token goes along so the server
/// stores the account id with the report.
///
/// [app] (version, build), [device] (platform, OS version, model) and
/// [settings] (the anonymised plan-settings summary, only when the person
/// opted in) are sent as given; the server caps each at a few KB of JSON
/// and the message at [maxMessage] characters.
class FeedbackService {
  /// The server's limit on the trimmed message.
  static const maxMessage = 5000;

  static final FeedbackService instance = FeedbackService();

  final http.Client _client;
  final BillingService _billing;
  FeedbackService({http.Client? client, BillingService? billing})
      : _client = client ?? http.Client(),
        _billing = billing ?? BillingService.instance;

  /// Sends one report and returns the id the server stored it under.
  /// Throws [FeedbackException] when the server refuses it or can't be
  /// reached.
  Future<int?> send({
    required FeedbackType type,
    required String message,
    String? email,
    Map<String, Object?>? app,
    Map<String, Object?>? device,
    Map<String, Object?>? settings,
  }) async {
    final text = message.trim();
    if (text.isEmpty) {
      throw const FeedbackException(400, 'message is required');
    }
    final reply = email?.trim() ?? '';
    final body = {
      'type': type.name,
      'message': text,
      if (reply.isNotEmpty) 'email': reply,
      if (app != null) 'app': app,
      if (device != null) 'device': device,
      if (settings != null) 'settings': settings,
    };
    final base = await _billing.getBaseUrl();
    final auth = await _billing.authHeaders();

    final http.Response res;
    try {
      res = await ServerStatus.instance.track(_client
          .post(
            Uri.parse('$base/api/feedback'),
            headers: {'Content-Type': 'application/json', ...auth},
            body: jsonEncode(body),
          )
          .timeout(const Duration(seconds: 30)));
    } catch (e) {
      throw FeedbackException(0, '$e');
    }
    if (res.statusCode < 200 || res.statusCode >= 300) {
      throw FeedbackException(res.statusCode, _errorFrom(res));
    }
    try {
      final json = jsonDecode(res.body);
      return json is Map && json['id'] is int ? json['id'] as int : null;
    } catch (_) {
      return null;
    }
  }

  static String _errorFrom(http.Response res) {
    try {
      final body = jsonDecode(res.body);
      if (body is Map && body['error'] is String) return body['error'];
    } catch (_) {}
    return 'HTTP ${res.statusCode}';
  }
}

class FeedbackException implements Exception {
  /// HTTP status, or 0 when the server couldn't be reached.
  final int statusCode;
  final String message;
  const FeedbackException(this.statusCode, this.message);

  /// `429`: too many reports from this network in the last hour.
  bool get isRateLimited => statusCode == 429;

  @override
  String toString() => 'FeedbackException($statusCode): $message';
}
