import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../models/models.dart';
import './calendar_engine/calendar_engine.dart';

// ── Exceptions ─────────────────────────────────────────────────────────────────

class MissingApiKeyException implements Exception {
  final AIProvider provider;
  const MissingApiKeyException(this.provider);

  @override
  String toString() =>
      'No API key configured for ${provider.name}. Go to Settings and add your key.';
}

class AiApiException implements Exception {
  final AIProvider provider;
  final int statusCode;
  final String body;
  const AiApiException(this.provider, this.statusCode, this.body);

  @override
  String toString() => '${provider.name} API error $statusCode: $body';
}

class AiParseException implements Exception {
  final String message;
  final String raw;
  const AiParseException(this.message, this.raw);

  @override
  String toString() => 'Failed to parse AI response: $message\nRaw: $raw';
}

// ── Abstract provider interface ────────────────────────────────────────────────

abstract interface class AiProvider {
  Future<String> complete({
    required String systemPrompt,
    required String userPrompt,
    required String model,
    required String apiKey,
    int maxTokens,
  });
}

// ── Concrete provider implementations ─────────────────────────────────────────

final class AnthropicProvider implements AiProvider {
  static const _endpoint = 'https://api.anthropic.com/v1/messages';
  static const _apiVersion = '2023-06-01';

  final http.Client _client;
  const AnthropicProvider(this._client);

  @override
  Future<String> complete({
    required String systemPrompt,
    required String userPrompt,
    required String model,
    required String apiKey,
    int maxTokens = 2048,
  }) async {
    final response = await _client.post(
      Uri.parse(_endpoint),
      headers: {
        HttpHeaders.contentTypeHeader: 'application/json',
        'x-api-key': apiKey,
        'anthropic-version': _apiVersion,
      },
      body: jsonEncode({
        'model': model,
        'max_tokens': maxTokens,
        'system': systemPrompt,
        'messages': [
          {'role': 'user', 'content': userPrompt},
        ],
      }),
    );

    if (response.statusCode != 200) {
      throw AiApiException(
          AIProvider.anthropic, response.statusCode, response.body);
    }

    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    final content = decoded['content'] as List<dynamic>;
    return content.first['text'] as String;
  }
}

final class OpenAIProvider implements AiProvider {
  static const _endpoint = 'https://api.openai.com/v1/chat/completions';

  final http.Client _client;
  const OpenAIProvider(this._client);

  @override
  Future<String> complete({
    required String systemPrompt,
    required String userPrompt,
    required String model,
    required String apiKey,
    int maxTokens = 2048,
  }) async {
    final response = await _client.post(
      Uri.parse(_endpoint),
      headers: {
        HttpHeaders.contentTypeHeader: 'application/json',
        HttpHeaders.authorizationHeader: 'Bearer $apiKey',
      },
      body: jsonEncode({
        'model': model,
        'max_tokens': maxTokens,
        'messages': [
          {'role': 'system', 'content': systemPrompt},
          {'role': 'user', 'content': userPrompt},
        ],
      }),
    );

    if (response.statusCode != 200) {
      throw AiApiException(
          AIProvider.openai, response.statusCode, response.body);
    }

    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    return decoded['choices'][0]['message']['content'] as String;
  }
}

// ── Key store ──────────────────────────────────────────────────────────────────

abstract interface class ApiKeyStore {
  Future<void> save(AIProvider provider, String key);
  Future<String?> load(AIProvider provider);
  Future<void> delete(AIProvider provider);
}

final class SharedPrefsKeyStore implements ApiKeyStore {
  static String _prefKey(AIProvider p) => '${p.name}_api_key';

  @override
  Future<void> save(AIProvider provider, String key) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefKey(provider), key);
  }

  @override
  Future<String?> load(AIProvider provider) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_prefKey(provider));
  }

  @override
  Future<void> delete(AIProvider provider) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_prefKey(provider));
  }
}

// ── Retry policy ───────────────────────────────────────────────────────────────

Future<T> withRetry<T>(
  Future<T> Function() fn, {
  int maxAttempts = 3,
  Duration initialDelay = const Duration(seconds: 1),
}) async {
  var delay = initialDelay;
  for (var attempt = 1; attempt <= maxAttempts; attempt++) {
    try {
      return await fn();
    } on AiApiException catch (e) {
      final retryable = e.statusCode == 429 || e.statusCode >= 500;
      if (!retryable || attempt == maxAttempts) rethrow;
      await Future<void>.delayed(delay);
      delay *= 2;
    } on SocketException {
      if (attempt == maxAttempts) rethrow;
      await Future<void>.delayed(delay);
      delay *= 2;
    }
  }
  throw StateError('Retry loop exited unexpectedly');
}

// ── Main service ───────────────────────────────────────────────────────────────

class AiService {
  // ── System prompt ──────────────────────────────────────────────────────────
  static const _systemPrompt = '''
Generate a valid JSON day plan.

SCHEDULING HIERARCHY (strict order):
1. user_prompt restrictions
2. template_blocks — fixed, never move or shrink
3. today_events + prep_events + post_action_events
4. Indicators — all remaining time goes here, nothing else

INDICATOR SCHEDULING:
- Each Objective has a list of metrics. Indicators are the ONLY things to schedule.
- Each metric has: action_type, action_description, allocated_minutes_today, urgency.
- Use allocated_minutes_today as the block duration for that metric.
- Higher urgency = schedule earlier in the day (but still respect energy windows).
- Use action_description as the block description.
- Use action_type as the block action.
- Do NOT invent tasks. Do NOT add creative/chill/free blocks unless the user has no metrics.
- Add short rest blocks (10–15 min) between long metric sessions to sustain focus.

ENERGY WINDOWS:
- energy_peak: cognitively demanding metrics (learning, work, creative)
- energy_valley: lighter metrics (admin, personal) or rest

TIME RULES:
- Schedule only within usable_start/usable_end.
- Non-free active minutes must be within [target_active_min, target_active_max].
- Respect transition_buffer between blocks.

Return ONLY valid JSON — no markdown, no explanation outside the JSON:
{
  "blocks": [
    {
      "start": "HH:MM",
      "end": "HH:MM",
      "action": "work|meeting|exercise|meal|learning|admin|creative|rest|free|commute|personal",
      "description": "...",
      "priority": 1,
      "is_free": false
    }
  ],
  "reasoning": "Brief explanation of scheduling decisions"
}
''';

  final ApiKeyStore _keyStore;
  final Map<AIProvider, AiProvider> _providers;
  final int _maxTokens;
  final Duration _timeout;

  AiService({
    ApiKeyStore? keyStore,
    http.Client? httpClient,
    int maxTokens = 2048,
    Duration timeout = const Duration(seconds: 60),
  })  : _keyStore = keyStore ?? SharedPrefsKeyStore(),
        _maxTokens = maxTokens,
        _timeout = timeout,
        _providers = _buildProviders(httpClient ?? http.Client());

  static Map<AIProvider, AiProvider> _buildProviders(http.Client client) => {
        AIProvider.anthropic: AnthropicProvider(client),
        AIProvider.openai: OpenAIProvider(client),
      };

  // ── Key management ─────────────────────────────────────────────────────────

  Future<void> saveApiKey(AIProvider provider, String key) =>
      _keyStore.save(provider, key);

  Future<String?> getApiKey(AIProvider provider) => _keyStore.load(provider);

  // ── Public plan API ────────────────────────────────────────────────────────

  Future<DayPlan> generatePlan({
    required Map<String, dynamic> ctx,
    required UserConfig cfg,
  }) async {
    final prompt = _buildGeneratePrompt(ctx);
    final raw = await _callWithRetry(cfg, prompt);
    return _parseResponse(raw, ctx, cfg);
  }

  Future<DayPlan> adjustPlan({
    required DayPlan plan,
    required String userRequest,
    required Map<String, dynamic> ctx,
    required UserConfig cfg,
  }) async {
    final prompt = _buildAdjustPrompt(plan, userRequest, ctx);
    final raw = await _callWithRetry(cfg, prompt);
    return _parseResponse(raw, ctx, cfg);
  }

  // ── Indicator generation ───────────────────────────────────────────────────

  static const _metricSystemPrompt = '''
You are a life-coach assistant. Given a life goal, suggest 2–5 concrete, 
actionable metrics that make achieving that goal inevitable if completed.

Each metric must be:
- Specific and measurable (a number you can count)
- Directly causally linked to the goal
- Completable by the goal deadline

Return ONLY valid JSON, no markdown:
{
  "metrics": [
    {
      "name": "Short name for the metric",
      "unit": "problems|books|sessions|hours|km…",
      "target": 10000,
      "action_type": "work|exercise|learning|creative|personal|admin",
      "action_description": "What exactly the person does in a session",
      "minutes_per_unit": 3
    }
  ]
}

action_type must be one of: work, meeting, exercise, meal, learning, admin, creative, rest, free, commute, personal.
minutes_per_unit is how many minutes of focused work yield one unit of progress.
Keep targets realistic for the deadline given.
''';

  /// Returns raw metric maps with keys:
  /// name, unit, target, action_type, action_description, minutes_per_unit.
  /// The form screen converts these into _IndicatorDraft objects.
  Future<List<Map<String, dynamic>>> generateIndicators({
    required String ObjectiveName,
    required String ObjectiveDescription,
    required String ObjectiveUnit,
    required double ObjectiveGoal,
    required DateTime ObjectiveDeadline,
    required UserConfig cfg,
  }) async {
    final daysUntil = ObjectiveDeadline.difference(DateTime.now()).inDays;
    final prompt = '''
Goal: $ObjectiveName
Description: ${ObjectiveDescription.isEmpty ? 'None provided' : ObjectiveDescription}
Target: $ObjectiveGoal $ObjectiveUnit
Deadline: ${ObjectiveDeadline.toIso8601String().substring(0, 10)} ($daysUntil days from now)

Suggest metrics that make this goal inevitable.
''';

    final raw =
        await _callWithRetry(cfg, prompt, systemPrompt: _metricSystemPrompt);
    final clean = _stripMarkdownFences(raw);
    final Map<String, dynamic> data;
    try {
      data = jsonDecode(clean) as Map<String, dynamic>;
    } catch (e) {
      throw AiParseException('Invalid JSON in metric response', raw);
    }
    if (data['metrics'] is! List) {
      throw AiParseException('"metrics" missing or not a list', raw);
    }
    return (data['metrics'] as List)
        .map((e) => Map<String, dynamic>.from(e as Map))
        .toList();
  }

  // ── Prompt builders ────────────────────────────────────────────────────────

  static String _buildGeneratePrompt(Map<String, dynamic> ctx) {
    final userNote = (ctx['user_prompt'] as String? ?? '').trim();
    final restriction =
        userNote.isNotEmpty ? '\nUSER RESTRICTIONS: $userNote\n' : '';
    return 'Generate a day plan for ${ctx['weekday']} ${ctx['target_date']}.'
        '$restriction\nCONTEXT:\n${jsonEncode(ctx)}';
  }

  static String _buildAdjustPrompt(
    DayPlan plan,
    String userRequest,
    Map<String, dynamic> ctx,
  ) {
    final currentTime = ctx['current_time'] as String? ?? '';
    final isReplanning = ctx['is_replanning'] as bool? ?? false;

    final existingBlocks = plan.blocks.map((b) => {
          'start': _formatTime(b.start),
          'end': _formatTime(b.end),
          'action': b.action.name,
          'description': b.description,
          'is_free': b.isFree,
        });

    final replanNote = isReplanning && currentTime.isNotEmpty
        ? '\nIMPORTANT: Current time is $currentTime. '
            'Blocks before $currentTime are already done — keep them unchanged. '
            'Only reschedule blocks from $currentTime onward.\n'
        : '';

    return 'USER REQUEST: $userRequest'
        '$replanNote'
        '\nCURRENT PLAN:\n${jsonEncode(existingBlocks.toList())}'
        '\nCONTEXT:\n${jsonEncode(ctx)}'
        '\nApply the change respecting all rules. Return the COMPLETE updated plan.';
  }

  // ── AI dispatch with retry + timeout ──────────────────────────────────────

  Future<String> _callWithRetry(UserConfig cfg, String prompt,
      {String? systemPrompt}) {
    return withRetry(
      () => _callAi(cfg, prompt, systemPrompt: systemPrompt).timeout(
        _timeout,
        onTimeout: () => throw TimeoutException(
          'AI request timed out after ${_timeout.inSeconds}s',
        ),
      ),
    );
  }

  Future<String> _callAi(UserConfig cfg, String prompt,
      {String? systemPrompt}) async {
    final key = await _keyStore.load(cfg.aiProvider);
    if (key == null || key.isEmpty)
      throw MissingApiKeyException(cfg.aiProvider);

    final provider = _providers[cfg.aiProvider];
    if (provider == null) {
      throw UnsupportedError('No provider registered for ${cfg.aiProvider}');
    }

    return provider.complete(
      systemPrompt: systemPrompt ?? _systemPrompt,
      userPrompt: prompt,
      model: cfg.aiModel,
      apiKey: key,
      maxTokens: _maxTokens,
    );
  }

  // ── Response parser ────────────────────────────────────────────────────────

  static DayPlan _parseResponse(
    String raw,
    Map<String, dynamic> ctx,
    UserConfig cfg,
  ) {
    final clean = _stripMarkdownFences(raw);
    final Map<String, dynamic> data;
    try {
      data = jsonDecode(clean) as Map<String, dynamic>;
    } catch (e) {
      throw AiParseException('Invalid JSON', raw);
    }

    if (data['blocks'] is! List) {
      throw AiParseException('"blocks" missing or not a list', raw);
    }

    final level = ActivationLevel.values.byName(
      ctx['activation_level'] as String? ?? ActivationLevel.normal.name,
    );
    final date = DateTime.parse(ctx['target_date'] as String);

    final blocks = (data['blocks'] as List)
        .asMap()
        .entries
        .map((e) => _parseBlock(e.value as Map<String, dynamic>,
            index: e.key, raw: raw))
        .toList()
      ..sort(_compareByStart);

    final warnings = _validatePlan(blocks, ctx, cfg);

    return DayPlan(
      targetDate: date,
      activationLevel: level,
      blocks: blocks,
      contextSwitches: CalendarEngine.countSwitches(blocks),
      aiReasoning: data['reasoning'] as String? ?? '',
      warnings: warnings,
    );
  }

  static DayBlock _parseBlock(
    Map<String, dynamic> b, {
    required int index,
    required String raw,
  }) {
    try {
      return DayBlock(
        start: _parseTime(b['start'] as String),
        end: _parseTime(b['end'] as String),
        action: ActionType.fromString(b['action'] as String? ?? 'free'),
        description: b['description'] as String? ?? '',
        priority: (b['priority'] as num?)?.toInt() ?? 2,
        origin: b['origin'] as String? ?? 'ai',
        isFree: b['is_free'] as bool? ?? false,
      );
    } catch (e) {
      throw AiParseException('Block $index is malformed: $e', raw);
    }
  }

  static List<String> _validatePlan(
    List<DayBlock> blocks,
    Map<String, dynamic> ctx,
    UserConfig cfg,
  ) {
    final warnings = List<String>.from(ctx['warnings'] as List? ?? []);
    final switches = CalendarEngine.countSwitches(blocks);
    final activeMins = blocks
        .where((b) => !b.isFree)
        .fold<int>(0, (sum, b) => sum + b.durationMinutes);
    final minActive = ctx['target_active_min'] as int? ?? 0;
    final maxActive = ctx['target_active_max'] as int? ?? 1440;

    if (switches > cfg.maxContextSwitches) {
      warnings.add(
          '⚠️ Context switches: $switches (max ${cfg.maxContextSwitches}).');
    }
    if (activeMins < minActive) {
      warnings.add(
          '⚠️ Active time (${activeMins}min) is below the minimum (${minActive}min).');
    }
    if (activeMins > maxActive) {
      warnings.add(
          '⚠️ Active time (${activeMins}min) exceeds the maximum (${maxActive}min).');
    }

    return warnings;
  }

  // ── Helpers ────────────────────────────────────────────────────────────────

  static TimeOfDay _parseTime(String hhmm) {
    final parts = hhmm.split(':');
    if (parts.length != 2) throw FormatException('Invalid time: $hhmm');
    return TimeOfDay(hour: int.parse(parts[0]), minute: int.parse(parts[1]));
  }

  static String _formatTime(TimeOfDay t) =>
      '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

  static String _stripMarkdownFences(String raw) => raw
      .trim()
      .replaceAll(RegExp(r'^```json\s*', multiLine: true), '')
      .replaceAll(RegExp(r'^```\s*', multiLine: true), '')
      .replaceAll(RegExp(r'\s*```$', multiLine: true), '')
      .trim();

  static int _compareByStart(DayBlock a, DayBlock b) {
    final am = a.start.hour * 60 + a.start.minute;
    final bm = b.start.hour * 60 + b.start.minute;
    return am.compareTo(bm);
  }
}
