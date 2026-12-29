import 'dart:convert';

import 'package:ai_calendar/models/models.dart';
import 'package:ai_calendar/services/ai_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

/// The Anthropic provider's reading of a reply: current models think first,
/// so the answer can follow a `thinking` block.
void main() {
  Future<String> reply(Object body, {int status = 200}) {
    final client = MockClient((_) async => http.Response(
        body is String ? body : jsonEncode(body), status));
    return AnthropicProvider(client).complete(
        systemPrompt: 's', userPrompt: 'u', model: 'm', apiKey: 'k');
  }

  test('reads the text after a thinking block', () async {
    expect(
        await reply({
          'stop_reason': 'end_turn',
          'content': [
            {'type': 'thinking', 'thinking': '', 'signature': 'x'},
            {'type': 'text', 'text': '{"a":'},
            {'type': 'text', 'text': '1}'},
          ],
        }),
        '{"a":1}');
  });

  test('a cut-off or refused reply is an unexpected-format error', () async {
    for (final stop in ['max_tokens', 'refusal']) {
      await expectLater(
          reply({
            'stop_reason': stop,
            'content': [
              {'type': 'text', 'text': '{"a":'}
            ],
          }),
          throwsA(isA<AiApiException>()
              .having((e) => e.statusCode, 'statusCode', 0)));
    }
  });

  test('an HTML page answered with 200 is an unexpected-format error',
      () async {
    await expectLater(reply('<html>Login to Wi-Fi</html>'),
        throwsA(isA<AiApiException>().having((e) => e.statusCode, 'code', 0)));
  });

  test('the request leaves room for thinking on top of the answer', () async {
    late Map<String, dynamic> sent;
    final client = MockClient((req) async {
      sent = jsonDecode(req.body) as Map<String, dynamic>;
      return http.Response(
          jsonEncode({
            'content': [
              {'type': 'text', 'text': 'ok'}
            ]
          }),
          200);
    });
    await AnthropicProvider(client).complete(
        systemPrompt: 's',
        userPrompt: 'u',
        model: kDefaultAnthropicModel,
        apiKey: 'k',
        maxTokens: 2048);
    expect(sent['max_tokens'], greaterThan(2048));
  });
}
