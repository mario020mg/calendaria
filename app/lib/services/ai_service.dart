import 'dart:async';
import 'dart:collection';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/l10n.dart';
import '../models/models.dart';
import '../utils/ai_language.dart';
import '../utils/rep_split.dart';
import '../utils/step_deadlines.dart';
import './auth_service.dart';
import './billing_service.dart';
import './calendar_engine/calendar_engine.dart';
import './server_status.dart';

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

/// The user chose "Luego" ([AiMode.none]): AI features ask to pick an AI in
/// Settings → AI.
class AiDisabledException implements Exception {
  const AiDisabledException();

  @override
  String toString() => 'No AI chosen. Pick one in Settings → AI.';
}

/// Why DuaStella AI ([AiMode.duastella]) refused a call.
enum DuaStellaAiError { signedOut, notPremium }

class DuaStellaAiException implements Exception {
  final DuaStellaAiError error;
  const DuaStellaAiException(this.error);

  @override
  String toString() => 'DuaStella AI unavailable: ${error.name}';
}

class AiParseException implements Exception {
  final String message;
  final String raw;
  const AiParseException(this.message, this.raw);

  @override
  String toString() => 'Failed to parse AI response: $message\nRaw: $raw';
}

// ── Abstract provider interface ────────────────────────────────────────────────

/// An image sent to the AI alongside the prompt (e.g. a photo of a
/// timetable): its bytes and MIME type (`image/jpeg`, `image/png`, ...).
class AiImage {
  final List<int> bytes;
  final String mediaType;
  const AiImage(this.bytes, this.mediaType);

  String get base64Data => base64Encode(bytes);
}

abstract interface class AiProvider {
  Future<String> complete({
    required String systemPrompt,
    required String userPrompt,
    required String model,
    required String apiKey,
    int maxTokens,
    List<AiImage> images,
  });
}

// ── Concrete provider implementations ─────────────────────────────────────────

final class AnthropicProvider implements AiProvider {
  static const _endpoint = 'https://api.anthropic.com/v1/messages';
  static const _apiVersion = '2023-06-01';
  static const _thinkingHeadroom = 8000;

  final http.Client _client;
  const AnthropicProvider(this._client);

  @override
  Future<String> complete({
    required String systemPrompt,
    required String userPrompt,
    required String model,
    required String apiKey,
    int maxTokens = 2048,
    List<AiImage> images = const [],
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
        // Current models think by default, and thinking counts in this
        // budget: room on top so the answer itself isn't cut off.
        'max_tokens': maxTokens + _thinkingHeadroom,
        'system': systemPrompt,
        'messages': [
          {
            'role': 'user',
            // Plain text, or the images followed by the text.
            'content': images.isEmpty
                ? userPrompt
                : [
                    for (final i in images)
                      {
                        'type': 'image',
                        'source': {
                          'type': 'base64',
                          'media_type': i.mediaType,
                          'data': i.base64Data,
                        },
                      },
                    {'type': 'text', 'text': userPrompt},
                  ],
          },
        ],
      }),
    );

    if (response.statusCode != 200) {
      throw AiApiException(
          AIProvider.anthropic, response.statusCode, response.body);
    }

    final decoded = decodeJsonObject(AIProvider.anthropic, response.body);
    // A refused or cut-off answer is not a usable one: say so instead of
    // failing later on half a JSON.
    final stop = decoded['stop_reason'];
    if (stop == 'refusal' || stop == 'max_tokens') {
      throw AiApiException(
          AIProvider.anthropic, 0, 'Unusable response: stop_reason $stop');
    }
    final content = decoded['content'];
    if (content is! List || content.isEmpty) {
      throw const AiApiException(AIProvider.anthropic, 0,
          'Malformed response: empty or missing "content" array');
    }
    // Current models think first, so the answer can follow `thinking`
    // blocks: join every `text` block, like the server (server/src/ai.js).
    final text = content
        .whereType<Map>()
        .where((b) => b['type'] == 'text' && b['text'] is String)
        .map((b) => b['text'] as String)
        .join();
    if (text.isEmpty) {
      throw const AiApiException(AIProvider.anthropic, 0,
          'Malformed response: no "text" content block');
    }
    return text;
  }
}

/// [body] decoded as a JSON object, or an [AiApiException] with status 0
/// ("unexpected format") when it isn't one -- e.g. a captive-portal or proxy
/// HTML page answered with 200.
Map<String, dynamic> decodeJsonObject(AIProvider provider, String body) {
  try {
    final decoded = jsonDecode(body);
    if (decoded is Map<String, dynamic>) return decoded;
  } on FormatException {
    // Falls through to the exception below.
  }
  throw AiApiException(provider, 0, 'Malformed response: not a JSON object');
}

final class OpenAIProvider implements AiProvider {
  static const _endpoint = 'https://api.openai.com/v1/chat/completions';
  static const _reasoningHeadroom = 4000;
  static bool _isReasoningModel(String model) =>
      RegExp(r'^(gpt-5|o\d)').hasMatch(model);

  final http.Client _client;
  const OpenAIProvider(this._client);

  @override
  Future<String> complete({
    required String systemPrompt,
    required String userPrompt,
    required String model,
    required String apiKey,
    int maxTokens = 2048,
    List<AiImage> images = const [],
  }) async {
    final reasoning = _isReasoningModel(model);
    final response = await _client.post(
      Uri.parse(_endpoint),
      headers: {
        HttpHeaders.contentTypeHeader: 'application/json',
        HttpHeaders.authorizationHeader: 'Bearer $apiKey',
      },
      body: jsonEncode({
        'model': model,
        // Newer models reject `max_tokens`. Reasoning models count their
        // hidden reasoning in this budget, so they get low effort and room
        // on top or they can answer nothing (mirrors server/src/ai.js).
        'max_completion_tokens':
            reasoning ? maxTokens + _reasoningHeadroom : maxTokens,
        if (reasoning) 'reasoning_effort': 'low',
        'messages': [
          {'role': 'system', 'content': systemPrompt},
          {
            'role': 'user',
            // Plain text, or the text followed by the images.
            'content': images.isEmpty
                ? userPrompt
                : [
                    {'type': 'text', 'text': userPrompt},
                    for (final i in images)
                      {
                        'type': 'image_url',
                        'image_url': {
                          'url': 'data:${i.mediaType};base64,${i.base64Data}',
                        },
                      },
                  ],
          },
        ],
      }),
    );

    if (response.statusCode != 200) {
      throw AiApiException(
          AIProvider.openai, response.statusCode, response.body);
    }

    final decoded = decodeJsonObject(AIProvider.openai, response.body);
    final choices = decoded['choices'];
    if (choices is! List || choices.isEmpty) {
      throw const AiApiException(AIProvider.openai, 0,
          'Malformed response: empty or missing "choices" array');
    }
    final first = choices.first;
    final finish = first is Map ? first['finish_reason'] : null;
    if (finish == 'length' || finish == 'content_filter') {
      throw AiApiException(
          AIProvider.openai, 0, 'Unusable response: finish_reason $finish');
    }
    final message = first is Map ? first['message'] : null;
    final content = message is Map ? message['content'] : null;
    if (content is! String) {
      throw const AiApiException(AIProvider.openai, 0,
          'Malformed response: missing "message.content" field');
    }
    return content;
  }
}

/// DuaStella AI: the same call, sent to our server (`POST /api/ai`, see
/// `server/src/ai.js`) with the account's session instead of an API key.
/// The server picks the provider and model and pays for the call, for
/// Premium accounts only. [apiKey] and [model] are ignored.
final class DuaStellaProvider implements AiProvider {
  final http.Client _client;
  final AuthService _auth;
  const DuaStellaProvider(this._client, this._auth);

  @override
  Future<String> complete({
    required String systemPrompt,
    required String userPrompt,
    required String model,
    required String apiKey,
    int maxTokens = 2048,
    List<AiImage> images = const [],
  }) async {
    final headers = await _auth.authHeaders();
    if (headers.isEmpty) {
      throw const DuaStellaAiException(DuaStellaAiError.signedOut);
    }
    final base = await BillingService.instance.getBaseUrl();
    final response = await ServerStatus.instance.track(_client.post(
      Uri.parse('$base/api/ai'),
      headers: {
        HttpHeaders.contentTypeHeader: 'application/json',
        ...headers,
      },
      body: jsonEncode({
        'system': systemPrompt,
        'prompt': userPrompt,
        'maxTokens': maxTokens,
        'images': [
          for (final i in images)
            {'mediaType': i.mediaType, 'data': i.base64Data},
        ],
      }),
    ));

    if (response.statusCode == 401) {
      throw const DuaStellaAiException(DuaStellaAiError.signedOut);
    }
    if (response.statusCode == 403) {
      throw const DuaStellaAiException(DuaStellaAiError.notPremium);
    }
    if (response.statusCode != 200) {
      throw AiApiException(
          AIProvider.anthropic, response.statusCode, response.body);
    }
    final decoded = decodeJsonObject(AIProvider.anthropic, response.body);
    final text = decoded['text'];
    if (text is! String) {
      throw const AiApiException(
          AIProvider.anthropic, 0, 'Malformed response: missing "text" field');
    }
    return text;
  }
}

// ── Key store ──────────────────────────────────────────────────────────────────

abstract interface class ApiKeyStore {
  Future<void> save(AIProvider provider, String key);
  Future<String?> load(AIProvider provider);
  Future<void> delete(AIProvider provider);
}

/// Keeps the user's own Anthropic/OpenAI key in the OS secure store
/// (Keychain on iOS/macOS, Keystore-backed encrypted prefs on Android, DPAPI
/// on Windows, libsecret on Linux, WebCrypto-encrypted storage on web). The
/// key never goes in the database or `shared_preferences`, so sync never
/// sees it; it is only sent to api.anthropic.com / api.openai.com.
///
/// Installs from before this kept the key in plain `shared_preferences`
/// under the same name: the first [load] moves it here and deletes the old
/// entry.
final class SecureKeyStore implements ApiKeyStore {
  static const _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
  );

  static String _keyName(AIProvider p) => '${p.name}_api_key';

  @override
  Future<void> save(AIProvider provider, String key) async {
    await _storage.write(key: _keyName(provider), value: key);
    await _removeLegacy(provider);
  }

  @override
  Future<String?> load(AIProvider provider) async {
    final name = _keyName(provider);
    final stored = await _storage.read(key: name);
    if (stored != null) return stored;
    final prefs = await SharedPreferences.getInstance();
    final legacy = prefs.getString(name);
    if (legacy == null) return null;
    await _storage.write(key: name, value: legacy);
    await prefs.remove(name);
    return legacy;
  }

  @override
  Future<void> delete(AIProvider provider) async {
    await _storage.delete(key: _keyName(provider));
    await _removeLegacy(provider);
  }

  static Future<void> _removeLegacy(AIProvider provider) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyName(provider));
  }
}

// ── Retry policy ───────────────────────────────────────────────────────────────

/// Retries quick, passing failures (429, 5xx, no network) up to
/// [maxAttempts] times. A failure that came after [slowFailure] or more --
/// a timeout, or the server giving up on a slow AI -- is not retried: the
/// next try would be just as slow, and the user would wait minutes for the
/// same error.
Future<T> withRetry<T>(
  Future<T> Function() fn, {
  int maxAttempts = 3,
  Duration initialDelay = const Duration(seconds: 1),
  Duration slowFailure = const Duration(seconds: 15),
}) async {
  var delay = initialDelay;
  for (var attempt = 1; attempt <= maxAttempts; attempt++) {
    final started = DateTime.now();
    bool giveUp() =>
        attempt == maxAttempts ||
        DateTime.now().difference(started) >= slowFailure;
    try {
      return await fn();
    } on AiApiException catch (e) {
      final retryable = e.statusCode == 429 || e.statusCode >= 500;
      if (!retryable || giveUp()) rethrow;
      await Future<void>.delayed(delay);
      delay *= 2;
    } on SocketException {
      if (giveUp()) rethrow;
      await Future<void>.delayed(delay);
      delay *= 2;
    } on http.ClientException {
      // A connection dropped mid-request or a failed TLS handshake: as
      // retryable as a SocketException.
      if (giveUp()) rethrow;
      await Future<void>.delayed(delay);
      delay *= 2;
    } on TimeoutException {
      // _callAi(...).timeout(...) throws a bare TimeoutException from
      // inside `fn`; caught here so a quick one (a short test timeout) can
      // still be retried, while a real slow one gives up (see giveUp).
      if (giveUp()) rethrow;
      await Future<void>.delayed(delay);
      delay *= 2;
    }
  }
  throw StateError('Retry loop exited unexpectedly');
}

/// An event read from the user's own words, to fill the event form for
/// review. [month] and [day] are null when the words give no date.
class EventDraft {
  final String name;
  final int? month;
  final int? day;

  /// The year of a one-off event; null = it repeats every year.
  final int? year;
  final int? durationMinutes;
  final EventSlot? slot;
  final int prepDays;
  final String notes;
  final ActivationLevel? minActivation;
  final List<PostEventAction> postActions;

  const EventDraft({
    required this.name,
    this.month,
    this.day,
    this.year,
    this.durationMinutes,
    this.slot,
    this.prepDays = 0,
    this.notes = '',
    this.minActivation,
    this.postActions = const [],
  });

  bool get hasDate => month != null && day != null;

  /// This event on the given date; everything else stays the same.
  EventDraft onDate(int month, int day, int? year) => EventDraft(
        name: name,
        month: month,
        day: day,
        year: year,
        durationMinutes: durationMinutes,
        slot: slot,
        prepDays: prepDays,
        notes: notes,
        minActivation: minActivation,
        postActions: postActions,
      );

  /// The event to save. Only for a draft that [hasDate].
  AnnualEvent toEvent() => AnnualEvent(
        name: name,
        month: month!,
        day: day!,
        year: year,
        durationMinutes: durationMinutes,
        slot: slot,
        prepDays: prepDays,
        notes: notes,
        minActivation: minActivation,
        postActions: postActions,
      );
}

// ── Main service ───────────────────────────────────────────────────────────────

class AiService {
  // ── System prompt ──────────────────────────────────────────────────────────
  static const _systemPrompt = '''
Generate a valid JSON day plan.

Always build the day in this order. daily_process already has the numbers
for steps 1–5; follow them, don't recompute them.

1. TIME AVAILABLE: usable_start–usable_end, at most target_active_max active
   minutes at today's activation level. A usable_end earlier than
   usable_start runs past midnight (09:00–01:00): blocks after midnight
   belong to this plan, written with their clock time ("00:30"), and come
   after the evening's.
2. REPS DUE TODAY: indicator_sessions lists, per indicator, the reps_today
   needed to reach its target by its deadline. This is the ONLY work to
   schedule besides steps 4–5. Do NOT invent tasks. Each session has:
   indicator_id, name, reps_today, minutes_per_rep,
   minutes_today, urgency (the same numbers appear per metric under
   objectives as allocated_reps_today / allocated_minutes_today).
3. TIME THEY TAKE: minutes_today per session (reps × minutes_per_rep).
4. EVENTS: a today_events entry with a slot (morning, afternoon, evening or
   allDay) takes that whole part of the day: one block from exactly
   slot_start to slot_end ("kind": "event"), and nothing else is scheduled
   in that time. A today_events entry with duration_minutes gets one block
   of exactly that length ("kind": "event"). An event with neither gets no
   block — the user finds the time for it. prep_events and
   post_action_events are context only.
5. FIXED SCHEDULE: template_blocks — never move, shrink or remove them;
   work around them.
6. SCHEDULE: place every indicator session in the time left.
   - user_prompt restrictions override everything above.
   - Schedule exactly reps_today reps and minutes_today minutes for every
     session. Every block must lie inside usable_start–usable_end; never
     schedule anything outside it. If not everything fits, leave out the
     least urgent reps instead.
   - Only whole reps: a session may be split into several blocks, each
     covering a whole number of reps and lasting reps × minutes_per_rep
     minutes. No block may last more than 300 minutes (5 hours); leave at
     least 15 minutes between two blocks of the same indicator. The only exception is a session whose reps_today ends in a
     fraction: that fraction goes in its last block.
   - Every indicator block must set "kind": "indicator", its "indicator_id"
     and its "reps".
   - Mental indicators (learning, work, creative, admin) start in
     energy_peak; exercise starts in energy_valley; the rest anywhere.
     Higher urgency gets the first pick of those hours.
   - Choose the block action (from the allowed action list) that best fits
     the indicator's name.
   - Keep similar work together: all mental blocks back to back, all
     physical ones (exercise) back to back. Never alternate them (no chess
     between two workouts). All blocks of one objective go together before
     the next objective starts (chess, then German — never chess, German,
     chess), its indicators one after the other.
   - Between long indicator sessions you may add short rest blocks (at most
     15 min, "kind": "rest").
   - Respect transition_buffer between blocks.
   - Leave any other time empty; do not add free, creative or filler blocks.
   - done_blocks were already completed today: keep them exactly as they are.
   - When is_today is true, nothing new may start before current_time.
   - Blocks never overlap each other.

LANGUAGE: context.language names the user's app language. Write "reasoning",
every "description" and any other text for the user in that language; keep
JSON keys and the kind/action values in English.

Return ONLY valid JSON — no markdown, no explanation outside the JSON:
{
  "blocks": [
    {
      "start": "HH:MM",
      "end": "HH:MM",
      "kind": "indicator|rest|fixed|event",
      "indicator_id": "only for kind indicator",
      "reps": 3,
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
  late final Map<AIProvider, AiProvider> _providers = _buildProviders(_client);
  final http.Client _client;
  final AuthService? _authOverride;
  final int _maxTokens;
  final Duration _timeout;

  AiService({
    ApiKeyStore? keyStore,
    http.Client? httpClient,
    AuthService? auth,
    int maxTokens = 2048,
    // Longer than the server's own AI timeout (AI_TIMEOUT_MS, 110 s), so
    // the server's answer -- even "gave up" -- arrives before ours runs out.
    Duration timeout = const Duration(seconds: 120),
  })  : _keyStore = keyStore ?? SecureKeyStore(),
        _client = httpClient ?? http.Client(),
        _authOverride = auth,
        _maxTokens = maxTokens,
        _timeout = timeout;

  static Map<AIProvider, AiProvider> _buildProviders(http.Client client) => {
        AIProvider.anthropic: AnthropicProvider(client),
        AIProvider.openai: OpenAIProvider(client),
      };

  AiProvider get _duaStella =>
      DuaStellaProvider(_client, _authOverride ?? AuthService.instance);

  // ── Key management ─────────────────────────────────────────────────────────

  Future<void> saveApiKey(AIProvider provider, String key) =>
      _keyStore.save(provider, key);

  Future<String?> getApiKey(AIProvider provider) => _keyStore.load(provider);

  /// Checks [key] against [provider] with a live, free call (listing the
  /// models): true if the provider accepts it, false if it answers 401/403.
  /// Any other answer throws [AiApiException]; no network throws as `http`
  /// does (see [describeError]). Nothing is saved.
  Future<bool> checkApiKey(AIProvider provider, String key) async {
    final request = switch (provider) {
      AIProvider.anthropic => _client.get(
          Uri.parse('https://api.anthropic.com/v1/models?limit=1'),
          headers: {'x-api-key': key, 'anthropic-version': '2023-06-01'}),
      AIProvider.openai => _client.get(
          Uri.parse('https://api.openai.com/v1/models'),
          headers: {HttpHeaders.authorizationHeader: 'Bearer $key'}),
    };
    final response = await request.timeout(const Duration(seconds: 20));
    if (response.statusCode == 200) return true;
    if (response.statusCode == 401 || response.statusCode == 403) {
      return false;
    }
    throw AiApiException(provider, response.statusCode, response.body);
  }

  // ── AI mode ────────────────────────────────────────────────────────────────

  static const _aiModeKey = 'ai_mode';

  /// The saved [AiMode], or null if none was ever chosen.
  static Future<AiMode?> savedAiMode() async {
    final prefs = await SharedPreferences.getInstance();
    final name = prefs.getString(_aiModeKey);
    return AiMode.values.where((m) => m.name == name).firstOrNull;
  }

  /// The [AiMode] AI calls use. Installs from before the choice existed
  /// (nothing saved) keep working as they did: with their own key.
  static Future<AiMode> getAiMode() async =>
      await savedAiMode() ?? AiMode.ownKey;

  static Future<void> saveAiMode(AiMode mode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_aiModeKey, mode.name);
  }

  /// Forgets the choice, so the introduction asks for it again (after
  /// picking DuaStella AI and then the Free plan).
  static Future<void> clearAiMode() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_aiModeKey);
  }

  // ── Public plan API ────────────────────────────────────────────────────────

  /// Builds the day's plan in the app, with no AI call (no API key, no
  /// network, instant). The same rules every AI plan is held to do all the
  /// work (see [_enforceIndicatorSessions]): fixed blocks and done blocks
  /// stay, today's events get their slot or time, then each indicator's reps
  /// go in one run, most behind first, mental work in the energy peak and
  /// exercise in the energy valley, inside the usable hours.
  static DayPlan buildLocalPlan({
    required Map<String, dynamic> ctx,
    required UserConfig cfg,
  }) {
    // The fixed commitments as they are: nothing to restore or warn about.
    final fixed = [
      for (final b in (ctx['template_blocks'] as List? ?? const []).cast<Map>())
        {...b, 'kind': 'fixed', 'is_free': false},
    ];
    final peak = ctx['energy_peak'] as Map?;
    final valley = ctx['energy_valley'] as Map?;
    final l = _textsFor(ctx);
    final reasoning = '${l.localPlanReasoning}'
        '${peak == null ? '' : l.localPlanPeak('${peak['start']}–${peak['end']}')}'
        '${valley == null ? '' : l.localPlanValley('${valley['start']}–${valley['end']}')}.';
    return _parseResponse(
        jsonEncode({'blocks': fixed, 'reasoning': reasoning}), ctx, cfg);
  }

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

  /// "Move to later", with the app's rules and no AI. The block at
  /// [blockIndex] goes after the next unfinished block (with none, it starts
  /// again at [now], or right after its own end when it hasn't started yet),
  /// and it and every unfinished block after it are placed again, in that
  /// order, at or after [now] and never before their own start, around
  /// everything that stays put: done blocks ([DayBlock.isDone] or in
  /// [doneIndices]), blocks before the moved one, fixed commitments, events
  /// and free time. Nothing goes outside the usable hours: an indicator
  /// block that doesn't fit keeps the whole reps that do and the rest goes
  /// to "No caben hoy" (`breakdown.unplaced`); any other block that doesn't
  /// fit becomes a warning. Done blocks come back with `isDone: true`, so the
  /// caller can mark them done again after `DayPlanDao.savePlan`.
  static DayPlan moveLater({
    required DayPlan plan,
    required int blockIndex,
    required TimeOfDay now,
    required UserConfig cfg,
    Set<int> doneIndices = const {},
    Locale? locale,
  }) {
    TimeUtils.useConfig(cfg);
    final blocks = plan.blocks;
    if (blockIndex < 0 || blockIndex >= blocks.length) return plan;
    bool isDone(int i) => blocks[i].isDone || doneIndices.contains(i);
    final moved = blocks[blockIndex];
    if (isDone(blockIndex) || moved.origin == 'fixed' || moved.isFree) {
      return plan;
    }

    DayBlock copy(DayBlock b,
            {int? start,
            int? end,
            String? description,
            double? reps,
            bool done = false}) =>
        DayBlock(
          start: start == null ? b.start : _fromMinutes(start),
          end: end == null ? b.end : _fromMinutes(end),
          action: b.action,
          description: description ?? b.description,
          priority: b.priority,
          origin: b.origin,
          isFree: b.isFree,
          isDone: done,
          metricId: b.metricId,
          reps: reps ?? b.reps,
        );

    final nowMin = _minutesOf(now);
    final movedStart = _minutesOf(moved.start);
    final windowEnd = _minutesOf(cfg.usableEnd);
    final buffer = cfg.transitionBufferMinutes;

    final kept = <DayBlock>[];
    final later = <DayBlock>[];
    for (var i = 0; i < blocks.length; i++) {
      if (i == blockIndex) continue;
      final b = blocks[i];
      if (isDone(i) ||
          b.origin == 'fixed' ||
          b.origin == 'event' ||
          b.isFree ||
          _minutesOf(b.start) < movedStart) {
        kept.add(copy(b, done: isDone(i)));
      } else {
        later.add(b);
      }
    }
    later.sort(_compareByStart);
    final jump = later.indexWhere((b) => b.origin != 'rest');
    final order = [...later]..insert(jump + 1, moved);

    var cursor = math.max(nowMin, _minutesOf(cfg.usableStart));
    if (jump == -1 && movedStart > nowMin) {
      cursor = math.max(cursor, _minutesOf(moved.end));
    }

    final l = l10nFor(locale);
    final warnings = [...plan.warnings];
    final unplaced = <int, UnplacedReps>{
      for (final u in plan.breakdown?.unplaced ?? const <UnplacedReps>[])
        u.metricId: u,
    };
    final placed = <DayBlock>[];
    for (final b in order) {
      final earliest =
          identical(b, moved) ? cursor : math.max(cursor, _minutesOf(b.start));
      final gaps = _gaps([...kept, ...placed], earliest, windowEnd, buffer);
      final duration = b.durationMinutes;
      final reps = b.reps;
      final metricId = b.metricId;
      int? start;
      var minutes = duration;
      var fitReps = reps;
      for (final (gapStart, gapEnd) in gaps) {
        if (gapEnd - gapStart >= duration) {
          start = gapStart;
          break;
        }
      }
      // Too long for any gap: an indicator block keeps the whole reps that
      // fit in the first gap with room for at least one.
      if (start == null && metricId != null && reps != null && reps > 0) {
        final perRep = duration / reps;
        for (final (gapStart, gapEnd) in gaps) {
          var k = reps.floorToDouble();
          if (k == reps) k -= 1;
          while (k >= 1 && (k * perRep - 1e-9).ceil() > gapEnd - gapStart) {
            k -= 1;
          }
          if (k >= 1) {
            start = gapStart;
            fitReps = k;
            minutes = (k * perRep - 1e-9).ceil();
            break;
          }
        }
      }
      if (start == null) fitReps = 0;

      if (start != null) {
        placed.add(copy(
          b,
          start: start,
          end: start + minutes,
          reps: fitReps,
          description:
              fitReps == reps ? null : _repTitle(fitReps!, _repLabel(b)),
        ));
        cursor = start + minutes;
      }
      if (metricId != null &&
          reps != null &&
          fitReps != null &&
          fitReps < reps - 1e-9) {
        final prev = unplaced[metricId];
        unplaced[metricId] = UnplacedReps(
          metricId: metricId,
          name: prev?.name ?? _repLabel(b),
          label: prev?.label ?? _repLabel(b),
          reps: (prev?.reps ?? 0) + reps - fitReps,
          minutesPerRep: prev?.minutesPerRep ?? duration / reps,
          action: b.action,
        );
      } else if (start == null && b.origin != 'rest') {
        warnings.add('📅 ${l.doesNotFitToday}: '
            '${b.description.isNotEmpty ? b.description : b.action.localized(l)}');
      }
    }

    final result = [...kept, ...placed]..sort(_compareByStart);
    final breakdown = plan.breakdown?.withUnplaced(unplaced.values.toList());
    // Without a breakdown to hold them, what didn't fit is a short note.
    if (breakdown == null) {
      for (final u in unplaced.values) {
        warnings
            .add('📅 ${l.doesNotFitToday}: ${u.name} (${_fmtReps(u.reps)})');
      }
    }
    return DayPlan(
      id: plan.id,
      targetDate: plan.targetDate,
      activationLevel: plan.activationLevel,
      contextSwitches: ScheduleAnalysis.countSwitches(result),
      aiReasoning: plan.aiReasoning,
      warnings: warnings,
      blocks: result,
      breakdown: breakdown,
    );
  }

  /// An indicator block's title for [reps] whole reps: "3 × Chess problems",
  /// or just "Chess problems" for one, so the plan reads at a glance.
  static String _repTitle(double reps, String label) =>
      reps == 1 ? label : '${_fmtReps(reps)} × $label';

  /// An indicator block's title without its rep count: "3 × Chess
  /// problems" → "Chess problems", "Reading · 2.5 pages" → "Reading".
  static String _repLabel(DayBlock b) {
    final d = b.description;
    final count = RegExp(r'^[\d.,]+ × ').firstMatch(d);
    if (count != null) return d.substring(count.end);
    final dot = d.lastIndexOf(' · ');
    return dot > 0 ? d.substring(0, dot) : d;
  }

  // ── Indicator generation ───────────────────────────────────────────────────

  /// Goals get their indicators in short phases (multi-phase prompting),
  /// with code checking each answer:
  /// 1. Breakdown ([_breakDown]): the goal is split into smaller parts, and
  ///    each part that can't be started right now is split again, one short
  ///    call per part, until every part at the bottom can.
  /// 2. Indicators ([_indicatorsSystemPrompt]): one per bottom part, done
  ///    once or repeated. The hours come from here. If an answer counts
  ///    time, has reps over 2 hours or repeats names ([_metricProblems]),
  ///    phase 2 is asked once more.
  /// With several goals, each goal runs on its own, in parallel. The free
  /// demo's prompt in `server/src/ai.js` keeps a one-phase version.
  static const _achievementRule = '''
An achievement is a result someone could check, with a number or a clear
test: "You solve 1800-rated puzzles", "You know the 100 irregular verbs",
"You run 10 km in under 60 min", "You pass a mock exam with 70%". Never a
feeling or a vague skill ("you understand X deeply", "you play with
confidence"), never an action to do, never a time spent, never a period
passed ("Week 3 done", "Semester 1 passed") unless the goal itself demands
that period (a 30-day streak, a course that must be passed by term).''';

  static const _indicatorsSystemPrompt = '''
You are a coach. You get a goal and its path tree: branches, each with its
achievements. For EACH branch, in order, give the one repeatable action
that reaches its achievements. Return ONLY this JSON:
{"dose": "", "warning": "", "metrics": [{"branch": 0, "name": "", "unit": "", "per_week": 0, "each": 0, "target": 0, "minutes_per_unit": 0, "once_per_day": false, "learning_rate": 0, "milestones": [{"at": 0, "title": ""}]}]}
- name: the action, 2 to 4 words, at most 30 characters, startable without
  thinking ("Solve 10 puzzles", "Easy 5 km run"). Every name different,
  saying what its branch covers ("Study year-1 subjects").
- unit: what one repetition produces: content learnt or a result (a
  puzzle, a chapter, an analysed game, a km, 10 words). Never hours,
  minutes, sessions or days. As small and easy as it can be: one takes a
  typical person minutes, never over 2 hours; a subject, a course or a
  book counts by its topics or chapters, never whole.
- target and minutes_per_unit: what a typical person really needs to reach
  the branch's last achievement, and what one unit takes them at the start.
- per_week and each: only for practice with no fixed amount, kept up
  until the deadline (km run, puzzles, games played, posts, messages):
  how many times a week a typical person does it, and how many units
  each time, on average over the whole way (a weekly long run growing
  from 10 to 30 km: per_week 1, each 20; two analysed games a week:
  per_week 2, each 1). The app works out the target from them. 0 and 0
  when the amount is fixed by what there is to do (chapters in the book,
  grammar points of the level, m² of wall, tasks to hand in): then the
  target is that amount. 0 and 0 too for something done one time or a
  daily habit.
- milestones: one per achievement, the title exactly as given, "at"
  ascending, the last one equal to target.
- once_per_day: true only for daily habits (then target = days).
- a branch with "once": true is done one time: target 1, the unit is what
  it leaves done ("problem bank found"). If it takes over 2 hours, count
  its pieces instead (m² tiled, walls built, circuits wired, units
  written): target = how many pieces.
- a branch's "minutes" is a guess of the whole job: target ×
  minutes_per_unit comes close to it.
- learning_rate: 0 for fixed-time actions or habits, 0.1–0.2 for varied
  tasks, 0.2–0.4 for the same task repeated.
- dose: one sentence with the total hours all this takes a typical person.
- warning: if that doesn't fit in the user's time before the deadline, say
  so and which deadline would; never shrink the work. Otherwise "".
Use plain, everyday words anyone understands; no jargon or rare words
("syllabus", "curriculum", "modules"): say "topics", "subjects", "lessons".
Write the texts in the language the LANGUAGE line names.
''';

  /// Units that count time rather than what gets done, in the app's
  /// languages: hours, minutes, sessions, days.
  static final _timeUnit = RegExp(
    r'(^|[^\p{L}])('
    r'h|hrs?|hours?|mins?|minutes?|sessions?|days?|weeks?|months?|'
    r'horas?|minutos?|sesi[oó]n|sesiones|d[ií]as?|semanas?|meses|'
    r'semaines?|mois|wochen?|monate?|settiman[ae]|mesi|'
    r'heures?|s[ée]ances?|jours?|stunden?|minuten?|sitzungen?|tage?|'
    r'ore|minuti|sessioni|giorni|uur|uren|sessies?|dagen|'
    r'timmar|timme|minuter|dagar|timer|minutter|dage|'
    r'tuntia?|minuuttia?|godzin[ay]?|minut[ya]?|sesj[ae]|dni|'
    r'hodin[ay]?|óra|perc|nap'
    r')($|[^\p{L}])',
    caseSensitive: false,
    unicode: true,
  );

  /// Words naming a period of time passed (semester, year, month, week,
  /// day) in the app's languages: a join or milestone titled by one is
  /// asked again (see [namesPeriod]).
  static final _timePeriod = RegExp(
    r'(^|[^\p{L}])('
    r'semesters?|terms?|quarters?|years?|months?|weeks?|days?|'
    r'semestres?|trimestres?|cuatrimestres?|a[ñn]os?|mes(es)?|semanas?|d[ií]as?|'
    r'ann[ée]es?|mois|semaines?|jours?|'
    r'semestern?|quartale?|jahre?s?|monate?s?|wochen?|tage?s?|'
    r'anni|anno|mesi|mese|settiman[ae]|giorni|giorno|'
    r'm[êe]s|meses|'
    r'jaar|jaren|maanden?|weken|kwartaal|dagen|'
    r'terminer?|[åa]r|m[åa]nad(er)?|veckor?|dagar|'
    r'semestr[ay]?|rok|lat|miesi[ąa]c[ey]?|tygodni[ea]?|dni'
    r')($|[^\p{L}])',
    caseSensitive: false,
    unicode: true,
  );

  /// Whether [title] names a period of time rather than what is achieved.
  @visibleForTesting
  static bool namesPeriod(String title) => _timePeriod.hasMatch(title);

  /// Whether metric map [m] counts time (see [_timeUnit]). A daily habit
  /// counting days is fine.
  static bool _countsTime(Map<String, dynamic> m) =>
      m['once_per_day'] != true &&
      _timeUnit.hasMatch(m['unit']?.toString() ?? '');

  /// What the AI knows about the user for metrics: where they start, the
  /// time they have and the goals already planned.
  static String _metricContext({
    String? startingPoint,
    int? spareMinutesPerDay,
    List<String> otherGoals = const [],
  }) {
    final start = startingPoint?.trim() ?? '';
    return [
      if (start.isNotEmpty) 'Starting point: $start',
      if (spareMinutesPerDay != null)
        'Time the user has for this: about $spareMinutesPerDay minutes a '
            'day, after their fixed schedule, events and other goals.',
      if (otherGoals.isNotEmpty)
        'Goals already planned (do not repeat their metrics): '
            '${otherGoals.join('; ')}',
    ].join('\n');
  }

  /// A daily habit's target becomes the days until the deadline. When a
  /// dose in hours is given and the other metrics add up to less than 80%
  /// of it, their targets (not the checkpoint's) grow until they reach it.
  /// The breakdown generation passes no dose: its work is what the parts
  /// take (see [_breakDown]). Work is counted on
  /// the practice curve (`learning_rate`, see [Metric.learningRate]), which
  /// is also clamped here to 0–0.5.
  @visibleForTesting
  static void applyDose(
      List<Map<String, dynamic>> metrics, Object? doseHours, int daysLeft) {
    for (final m in metrics) {
      final b = (m['learning_rate'] as num?)?.toDouble() ?? 0;
      m['learning_rate'] = b.clamp(0.0, 0.5);
    }
    double targetOf(Map m) => ((m['target'] as num?) ?? 0).toDouble();
    double workOf(Map m) => Metric(
          ObjectiveId: 0,
          name: '',
          unit: '',
          actionDescription: '',
          target: targetOf(m),
          startDate: DateTime(2000),
          deadline: DateTime(2000),
          timePerAction: ((m['minutes_per_unit'] as num?) ?? 30).toDouble(),
          learningRate: m['learning_rate'] as double,
        ).minutesForReps(0, targetOf(m));
    // Milestones keep their place along the branch when a target changes.
    final asked = [for (final m in metrics) targetOf(m)];
    void moveMilestones() {
      for (final (i, m) in metrics.indexed) {
        final list = m['milestones'];
        if (list is! List<Milestone> || asked[i] <= 0) continue;
        final factor = targetOf(m) / asked[i];
        if (factor == 1) continue;
        m['milestones'] = Milestone.listFrom(
            [for (final s in list) s.scaled(factor).toJson()],
            target: targetOf(m));
      }
    }

    for (final m in metrics) {
      // A part with its own, earlier date (see _metricsFor) runs until then.
      final days = m['days'] is int ? m['days'] as int : daysLeft;
      if (m['once_per_day'] == true && days > 0) m['target'] = days;
    }
    final dose = doseHours is num ? doseHours * 60.0 : 0.0;
    final scalable = [
      for (final m in metrics)
        if (m['once_per_day'] != true &&
            m['checkpoint'] != true &&
            targetOf(m) > 0)
          m,
    ];
    final need = dose -
        metrics
            .where((m) => !scalable.contains(m))
            .fold(0.0, (s, m) => s + workOf(m));
    double have() => scalable.fold(0.0, (s, m) => s + workOf(m));
    if (scalable.isNotEmpty && need > 0 && have() < 0.8 * need) {
      // Faster reps make the work grow slower than the targets: a few rounds.
      for (var round = 0; round < 8 && have() < need - 1; round++) {
        final factor = need / have();
        for (final m in scalable) {
          m['target'] = (targetOf(m) * factor).ceil();
        }
      }
    }
    moveMilestones();
  }

  /// Returns raw metric maps with keys:
  /// name, unit, target, minutes_per_unit.
  /// Every map also carries `sequential`: true when the AI says the metrics
  /// must be done in the returned order (a step-by-step objective, see
  /// Objective.sequential). The form screen converts these into
  /// _IndicatorDraft objects.
  // ── Fixed schedule from text ───────────────────────────────────────────────

  static const _templateSystemPrompt = '''
You turn a person's description of their fixed weekly schedule into blocks.
The description may be text, an image (a photo or screenshot of a timetable,
a work rota, a class schedule...), or both. Only include what they wrote or
what the image shows; never invent commitments.

Days are numbers: 0 = Monday, 1 = Tuesday, 2 = Wednesday, 3 = Thursday,
4 = Friday, 5 = Saturday, 6 = Sunday ("Monday to Friday" = [0,1,2,3,4],
"weekends" = [5,6], "every day" = [0..6]).
Times are 24-hour "HH:MM" ("8 am" = "08:00", "5 pm" or "17 pm" = "17:00").
A block may not cross midnight: split "22:00 to 02:00" into "22:00"–"23:59"
on that day and "00:00"–"02:00" on the next day.

Return ONLY valid JSON, no markdown:
{
  "blocks": [
    {
      "days": [0, 1, 2, 3, 4],
      "start": "08:00",
      "end": "17:00",
      "action": "work",
      "description": "Short name, e.g. Work"
    }
  ]
}

action must be one of: work, meeting, exercise, meal, learning, admin,
creative, rest, free, commute, personal.
''';

  /// Turns a free-text description of a fixed weekly schedule ("trabajo de
  /// 8 a 17 de lunes a viernes") into template blocks, one per day (with
  /// `templateId` 0 until saved). Entries with a bad day, an unreadable time
  /// or an end not after the start are skipped; the result may be empty.
  Future<List<TemplateBlock>> generateTemplateBlocks({
    required String text,
    required UserConfig cfg,
    // The app's active locale; descriptions come back in its language.
    Locale? locale,
    // A photo or screenshot of the schedule, read together with [text].
    AiImage? image,
  }) async {
    final described = text.trim().isEmpty
        ? 'My fixed schedule is in the image.'
        : 'My fixed schedule${image == null ? '' : ' (see also the image)'}:\n'
            '${text.trim()}';
    final prompt = '$described\n\n${aiLanguageInstruction(aiLanguage(locale))}';
    final raw = await _callWithRetry(cfg, prompt,
        systemPrompt: _templateSystemPrompt,
        images: [if (image != null) image]);
    final Map<String, dynamic> data;
    try {
      data = jsonDecode(_stripMarkdownFences(raw)) as Map<String, dynamic>;
    } catch (e) {
      throw AiParseException('Invalid JSON in schedule response', raw);
    }
    if (data['blocks'] is! List) {
      throw AiParseException('"blocks" missing or not a list', raw);
    }

    final result = <TemplateBlock>[];
    for (final b in data['blocks'] as List) {
      if (b is! Map) continue;
      final start = _tryMinutes(b['start']);
      final end = _tryMinutes(b['end']);
      if (start == null || end == null || end <= start) continue;
      final days = {
        for (final d in (b['days'] is List ? b['days'] as List : const []))
          if (d is num && d >= 0 && d <= 6) d.toInt(),
      }.toList()
        ..sort();
      for (final day in days) {
        result.add(TemplateBlock(
          templateId: 0,
          dayOfWeek: day,
          start: _fromMinutes(start),
          end: _fromMinutes(end),
          action: ActionType.fromString(b['action']?.toString() ?? 'work'),
          description: b['description']?.toString().trim() ?? '',
          priority: 3, // fixed commitments are always high priority
        ));
      }
    }
    return result;
  }

  // ── Event from text ────────────────────────────────────────────────────────

  static const _eventSystemPrompt = '''
You turn a person's description of one or more events into the fields of
calendar events. Use the date you are told is today to work out relative dates
("next Friday", "in two weeks").

Return ONLY valid JSON, no markdown:
{
  "events": [
    {
      "name": "Short name of the event",
      "month": 3,
      "day": 15,
      "year": 2027,
      "slot": null,
      "duration_minutes": 240,
      "prep_days": 30,
      "notes": "Place, start time and other details they gave",
      "min_activation": null,
      "post_actions": [
        {
          "description": "What to do after the event",
          "deadline_hours": 24,
          "action_type": "admin"
        }
      ]
    }
  ]
}

Rules:
- events: one entry per event they describe, in their order; never merge two
  events into one. The same event on several dates is one entry per date. If
  they describe no event, the list is empty.
- name: what the event is, without the date or the place.
- month, day: only from their words. If they give no date, both are null;
  never guess one. A date without a year is its next occurrence from today.
- year: the year of an event that happens once (an exam, a race, a trip, an
  appointment). null for one that repeats every year (a birthday, an
  anniversary, a national holiday).
- slot: morning, afternoon, evening or allDay when the event takes that whole
  part of the day (a wedding, a day trip), otherwise null. With a slot,
  duration_minutes is null.
- duration_minutes: how long they say it takes; if they don't say, a realistic
  estimate for that kind of event. null when it reserves no time of its own
  (someone else's birthday, a deadline).
- prep_days: days before the event they need to prepare, as they say; if they
  don't say, a realistic estimate (an exam or a race needs days or weeks, a
  dentist appointment 0).
- notes: the place, the start time and other details from their words; empty
  if there are none. Never invent any.
- min_activation: recovery, soft, normal, intense or sprint, only if they ask
  for that level of energy on the day; otherwise null.
- post_actions: only what they say must be done after the event, otherwise [].
  action_type is one of: work, meeting, exercise, meal, learning, admin,
  creative, rest, free, commute, personal.
''';

  /// Turns a free-text description of one or more events ("maratón de
  /// Valencia el 15 de marzo, 4 horas; dentista el viernes") into
  /// [EventDraft]s. [today] is what relative dates count from. The result may
  /// be empty.
  Future<List<EventDraft>> generateEventDrafts({
    required String text,
    required UserConfig cfg,
    // The app's active locale; name and notes come back in its language.
    Locale? locale,
    DateTime? today,
  }) async {
    final now = today ?? DateTime.now();
    final prompt = 'Today is ${_weekdayNames[now.weekday - 1]} '
        '${now.year}-${now.month.toString().padLeft(2, '0')}-'
        '${now.day.toString().padLeft(2, '0')}.\n'
        'My events:\n${text.trim()}\n\n'
        '${aiLanguageInstruction(aiLanguage(locale))}';
    final raw = await _callWithRetry(cfg, prompt,
        systemPrompt: _eventSystemPrompt, maxTokens: 4096);
    return parseEventDrafts(raw);
  }

  static const _weekdayNames = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  /// The most prep days and post-event hours an answer may set.
  static const _maxPrepDays = 365;
  static const _maxDeadlineHours = 24.0 * 365;

  /// Reads [generateEventDrafts]'s answer. Entries without a name are
  /// skipped, a date that doesn't exist counts as no date, and a value out of
  /// range as not given.
  @visibleForTesting
  static List<EventDraft> parseEventDrafts(String raw) {
    final Object? data;
    try {
      data = jsonDecode(_stripMarkdownFences(raw));
    } catch (e) {
      throw AiParseException('Invalid JSON in event response', raw);
    }
    final events = data is Map ? data['events'] : null;
    if (events is! List) {
      throw AiParseException('"events" missing or not a list', raw);
    }
    return [
      for (final e in events)
        if (e is Map) _parseEventDraft(e),
    ].whereType<EventDraft>().toList();
  }

  static EventDraft? _parseEventDraft(Map decoded) {
    final name = decoded['name']?.toString().trim() ?? '';
    if (name.isEmpty) return null;

    int? whole(Object? v) => v is num ? v.toInt() : null;
    var month = whole(decoded['month']);
    var day = whole(decoded['day']);
    var year = whole(decoded['year']);
    // Feb 29 of an annual event exists: check it against a leap year.
    final check = year ?? 2024;
    if (month == null ||
        day == null ||
        month < 1 ||
        month > 12 ||
        day < 1 ||
        DateTime(check, month, day).month != month) {
      month = null;
      day = null;
      year = null;
    }

    EventSlot? slot;
    for (final s in EventSlot.values) {
      if (s.name == decoded['slot']) slot = s;
    }
    ActivationLevel? activation;
    for (final a in ActivationLevel.values) {
      if (a.name == decoded['min_activation']) activation = a;
    }
    final duration = whole(decoded['duration_minutes']);
    final prep = whole(decoded['prep_days']);
    final actions = decoded['post_actions'];
    return EventDraft(
      name: name,
      month: month,
      day: day,
      year: year,
      slot: slot,
      // A slot already says how long the event takes.
      durationMinutes: slot == null &&
              duration != null &&
              duration >= 1 &&
              duration <= 24 * 60
          ? duration
          : null,
      prepDays: prep != null && prep >= 0 && prep <= _maxPrepDays ? prep : 0,
      notes: decoded['notes']?.toString().trim() ?? '',
      minActivation: activation,
      postActions: [
        for (final a in actions is List ? actions : const [])
          if (a is Map &&
              (a['description']?.toString().trim() ?? '').isNotEmpty)
            PostEventAction(
              eventId: 0,
              description: a['description'].toString().trim(),
              deadlineHours: switch (a['deadline_hours']) {
                final num h when h > 0 && h <= _maxDeadlineHours =>
                  h.toDouble(),
                _ => 24,
              },
              actionType: ActionType.fromString(
                  a['action_type']?.toString() ?? 'admin'),
            ),
      ],
    );
  }

  Future<List<Map<String, dynamic>>> generateIndicators({
    required String objectiveName,
    required String objectiveDescription,
    required String objectiveUnit,
    required double objectiveGoal,
    required DateTime objectiveDeadline,
    required UserConfig cfg,
    // The app's active locale; the metrics come back in its language.
    Locale? locale,
    // See _metricContext.
    String? startingPoint,
    int? spareMinutesPerDay,
    List<String> otherGoals = const [],
  }) async {
    final daysUntil = objectiveDeadline.difference(DateTime.now()).inDays;
    final language = aiLanguageInstruction(aiLanguage(locale));
    final goal = '''
Goal: $objectiveName
Description: ${objectiveDescription.isEmpty ? 'None provided' : objectiveDescription}
Target: $objectiveGoal $objectiveUnit
Deadline: ${objectiveDeadline.toIso8601String().substring(0, 10)} ($daysUntil days from now)
${_metricContext(startingPoint: startingPoint, spareMinutesPerDay: spareMinutesPerDay, otherGoals: otherGoals)}''';

    // Phase 1: the goal broken down until each part can be started now.
    final leaves = await _breakDown(cfg, goal, objectiveName, language);
    // Phase 2: one indicator per part, sized by what it takes.
    final r = await _metricsFor(cfg, goal, _leafBranches(leaves), language,
        daysLeft: daysUntil);
    _withGroups(r.metrics, leaves);
    // No dose to scale to: the work is what the tree takes (a daily habit
    // still runs every day until the deadline).
    applyDose(r.metrics, null, daysUntil);
    return [
      for (final m in r.metrics)
        _splitLongRepMap(m
          // The breakdown has no order: every part can be worked on.
          ..['sequential'] = false
          ..['max_reps_per_day'] = m['once_per_day'] == true ? 1.0 : null
          // How long it takes, and whether it fits, shown with them.
          ..['dose'] = r.dose
          ..['warning'] = r.warning),
    ];
  }

  /// One call to the AI, retried (see [_callWithRetry]). Tests override it
  /// to answer each phase in turn.
  @protected
  @visibleForTesting
  Future<String> callModel(UserConfig cfg, String prompt,
          {required String systemPrompt, required int maxTokens}) =>
      _callWithRetry(cfg, prompt,
          systemPrompt: systemPrompt, maxTokens: maxTokens);

  /// Asks [callModel] and reads its answer as a JSON object, returned with
  /// the raw text (for [AiParseException]s further on).
  Future<(Map<String, dynamic>, String)> _askJson(
    UserConfig cfg,
    String prompt, {
    required String systemPrompt,
    required int maxTokens,
    required String what,
  }) async {
    final raw = await callModel(cfg, prompt,
        systemPrompt: systemPrompt, maxTokens: maxTokens);
    final Object? data;
    try {
      data = jsonDecode(_stripMarkdownFences(raw));
    } catch (e) {
      throw AiParseException('Invalid JSON in $what response', raw);
    }
    if (data is! Map<String, dynamic>) {
      throw AiParseException('The $what response is not a JSON object', raw);
    }
    return (data, raw);
  }

  /// One step of [_breakDown]: whether a part can be started right now, and
  /// if not, the smaller parts it splits into.
  static const _splitSystemPrompt = '''
You are a coach. You get a goal and one part of the way to it. Answer one
question: HOW is this part achieved? Give the 2 to 4 things that, once
done, achieve it, the simplest way you know. Each names what it is about
("Solve past exams of Logic", not "Solve past exams").
Stop when no "how" is needed: someone could start it today knowing what
to do. A practice done again and again (solve problems, learn words,
run) or a job of many alike pieces (chapters, walls) stops there: its
count takes care of the rest; never split it into topics, pieces or
steps of progress. A one-time task of under an hour stops there too.
Rules:
- If the user listed the parts (subjects, phases, steps), use theirs,
  one each, in their order.
- One way only: never two methods for the same thing.
- For a skill, a level or an exam, the learning and practice itself,
  never only signing up, choosing or testing.
- Never planning, reminders or keeping track (the app does that), small
  paperwork (booking, paying, handing in) or things that come by
  themselves on the day.
- Never a period of time ("Week 1"), never a repeat of another part.
Return ONLY one of these JSON:
{"minutes": 0, "once": false, "actionable": true}
{"minutes": 0, "once": false, "actionable": false, "parts": ["", ""], "from_list": false, "by": {}, "needs": {}}
- minutes: how long the whole part takes a typical person, start to end.
- once: true for something done one time (find a book of solved problems,
  sign up for the exam), false for something done again and again (solve
  problems, learn words).
- actionable: true when no "how" is needed.
- parts: the answer to "how", 2 to 4 (up to 8 when they are the user's
  own list), each 2 to 6 words saying what to get or do.
- from_list: true when the parts are the user's own list.
- by: only for a part that must be done before the goal's deadline,
  because the user's words say so or put it in an earlier period
  (first-semester subjects, whose exams come before the second
  semester's): {"part": "YYYY-MM-DD"}, that part's date. {} otherwise.
- needs: only when splitting the goal itself, for a part that can't start
  until other parts are done: {"part": ["part it waits for"]} (walls wait
  for the roof insulation; the kitchen for the walls and the wiring).
  Only what it really needs: parts that can be done side by side wait for
  nothing, even when the user listed an order. {} otherwise.
Use plain, everyday words anyone understands; no jargon or rare words
("syllabus", "curriculum", "modules"): say "topics", "subjects", "lessons".
Write the parts in the language the LANGUAGE line names.
''';

  /// How deep the breakdown goes, and how many parts it ends in at most:
  /// guards so a runaway answer can't flood the tree, not design limits.
  static const _maxBreakdownDepth = 5;
  // 32: a list of eight items (eight subjects) split in four each still
  // fits; at 24, six subjects of four filled it, and one part more left
  // the last subject whole.
  static const _maxLeaves = 32;

  /// Parts one split may give: 2–4 normally, up to 8 when they are the
  /// user's own list (six subjects, six phases of works).
  static const _maxParts = 8;

  /// A one-time job the AI says takes this long or less is never split.
  static const _maxOneTimeMinutes = 60;

  /// A part's title for spotting the same part twice in a tree.
  static String _partKey(String title) => title
      .toLowerCase()
      .replaceAll(RegExp(r'[^\p{L}\p{N}]+', unicode: true), ' ')
      .trim();

  /// The goal broken down, as the user asked: a part that can't be started
  /// right now is split into smaller parts, and those again, until every
  /// part at the bottom can (or a guard stops it). One short call per part,
  /// the parts of a level in parallel. Returns the bottom parts, each with
  /// whether it is done once and the parts above it, from the goal down
  /// (the goal itself left out). A part whose call fails stays as it is;
  /// only a failure on the first one throws.
  ///
  /// With [start], only that part is broken down (the tree's "Too vague"
  /// and "Not for me"); with [forceSplit] it is split even if the AI would
  /// call it doable.
  Future<List<BreakdownLeaf>> _breakDown(
      UserConfig cfg, String goal, String goalName, String language,
      {BreakdownLeaf? start, bool forceSplit = false}) async {
    final leaves = <BreakdownLeaf>[];
    final isGoal = start == null;
    var level = <BreakdownLeaf>[
      start ??
          (
            title: goalName,
            once: false,
            minutes: null,
            above: const <String>[],
            by: null,
            needs: const <String>[]
          )
    ];
    // Every part in the tree so far: a part the AI names again elsewhere
    // ("Find the six subject names" under two parents) is left out.
    final used = <String>{
      _partKey(goalName),
      for (final n in level) ...[
        _partKey(n.title),
        for (final a in n.above) _partKey(a),
      ],
    };
    // The same parts as written, shown to each split call so branches
    // split side by side don't repeat each other.
    final named = <String>[];
    // Each part's place among its parent's parts, to give the bottom parts
    // back in the tree's order (first branch to the bottom, then the next):
    // the levels are asked in turn, so they come out level by level.
    final rank = <String, int>{};
    // Parents whose parts are the user's own list (their subjects, jobs).
    final lists = <String>{};
    // Parts given to items of such a list: alike items split alike ("Study
    // the topics" under every subject), so these are no repeats there.
    final mateParts = <String>{};
    String pathKey(BreakdownLeaf n) => [...n.above, n.title].join('\u0001');
    String parentKey(BreakdownLeaf n) => n.above.join('\u0001');
    bool isListItem(BreakdownLeaf n) => lists.contains(parentKey(n));
    // Whether [p], a part of [n], is already in the tree. Dropping a list
    // item's parts because a mate has the same ones left the last subject
    // with fewer than two, so it stayed whole: "Pass the subject" as one
    // 2-hour task.
    bool repeats(BreakdownLeaf n, String p) {
      final k = _partKey(p);
      return used.contains(k) && !(isListItem(n) && mateParts.contains(k));
    }

    List<String> othersFor(BreakdownLeaf n) => [
          for (final t in named)
            if (t != n.title && !n.above.contains(t)) t
        ];
    for (var depth = 0; level.isNotEmpty; depth++) {
      final answers = depth == _maxBreakdownDepth
          ? List<_Split?>.filled(level.length, null)
          : await Future.wait([
              for (final n in level)
                _split(cfg, goal, n, language,
                    isGoal: isGoal && depth == 0,
                    first: depth == 0,
                    forceSplit: forceSplit && depth == 0,
                    others: othersFor(n)),
            ]);
      // The goal's parts must be the user's own list when they wrote one
      // (their subjects, their jobs); the AI sometimes says so and still
      // gives its own ("Study the topics", "Pass the exams"). Asked once
      // more with the list spelled out; kept if it then uses more of it.
      final list = userList(goal);
      if (isGoal && depth == 0 && list.length >= 2) {
        final before = listItemsUsed(list, answers.first?.parts ?? const []);
        if (before * 2 < list.length) {
          try {
            final again = await _split(cfg, goal, level.first, language,
                isGoal: true,
                first: false,
                forceSplit: true,
                splitNote: 'The user listed the parts themselves: '
                    '${jsonEncode(list.take(_maxParts).toList())}. Use '
                    'theirs, one part each, in their order, with '
                    '"from_list": true.',
                others: const []);
            if (again != null &&
                listItemsUsed(list, again.parts) > before &&
                again.parts.length >= 2) {
              answers[0] = again;
            }
          } catch (e) {
            debugPrint('AiService: asking for the user\'s list failed: $e');
          }
        }
      }
      bool splits(BreakdownLeaf n, _Split? a) =>
          a != null && a.parts.where((p) => !repeats(n, p)).length >= 2;
      // Parts of one list of the user's are broken down alike: when some
      // split and others came back whole, those are asked again, told to
      // split like the others (a subject left as "363 problems" next to
      // subjects with lessons and past exams).
      if (depth > 0 && depth < _maxBreakdownDepth) {
        final redo = <int>[];
        for (final (i, n) in level.indexed) {
          if (!isListItem(n) || splits(n, answers[i])) continue;
          final a = answers[i];
          final short = a != null &&
              a.once &&
              a.minutes != null &&
              a.minutes! <= _maxOneTimeMinutes;
          final siblingSplits = [
            for (final (k, m) in level.indexed)
              if (k != i &&
                  parentKey(m) == parentKey(n) &&
                  splits(m, answers[k]))
                k
          ];
          if (!short && siblingSplits.isNotEmpty) redo.add(i);
        }
        if (redo.isNotEmpty) {
          final again = await Future.wait([
            for (final i in redo)
              () {
                final sibling = level.indexed.firstWhere((e) =>
                    e.$1 != i &&
                    parentKey(e.$2) == parentKey(level[i]) &&
                    splits(e.$2, answers[e.$1]));
                return _split(cfg, goal, level[i], language,
                    isGoal: false,
                    first: false,
                    forceSplit: true,
                    splitNote: 'It is one of a list of alike parts, and '
                        '"${sibling.$2.title}" was split into '
                        '${jsonEncode(answers[sibling.$1]!.parts)}: split '
                        'this one the same way.',
                    others: othersFor(level[i]));
              }(),
          ]);
          for (final (k, i) in redo.indexed) {
            if (splits(level[i], again[k])) answers[i] = again[k];
          }
        }
      }
      final next = <BreakdownLeaf>[];
      for (final (i, n) in level.indexed) {
        final a = answers[i];
        final parts = [
          for (final p in a?.parts ?? const <String>[])
            if (!repeats(n, p)) p
        ];
        final laterAtLeast = level.length - i - 1;
        final fits =
            leaves.length + next.length + parts.length + laterAtLeast <=
                _maxLeaves;
        if (parts.length < 2 || !fits) {
          leaves.add((
            title: n.title,
            once: a?.once ?? false,
            minutes: a?.minutes,
            above: n.above,
            by: n.by,
            needs: n.needs
          ));
          continue;
        }
        final above =
            isGoal && depth == 0 ? const <String>[] : [...n.above, n.title];
        // The user's list, whether or not the AI said so: the goal's parts
        // naming most of the items the user wrote.
        final ownList = isGoal &&
            depth == 0 &&
            list.length >= 2 &&
            listItemsUsed(list, parts) * 2 >= list.length;
        if (a!.fromUser || ownList) lists.add(above.join('\u0001'));
        for (final (k, p) in parts.indexed) {
          used.add(_partKey(p));
          if (isListItem(n)) mateParts.add(_partKey(p));
          named.add(p);
          final child = (
            title: p,
            once: false,
            minutes: null,
            above: above,
            // A date of its own, or its parent's.
            by: a.by[p] ?? n.by,
            // Right under the goal: the branches it waits for; deeper, its
            // branch's.
            needs: isGoal && depth == 0 ? a.needs[p] ?? const [] : n.needs
          );
          rank[pathKey(child)] = k;
          next.add(child);
        }
      }
      level = next;
    }
    final ordered = treeOrder(leaves, (path) => rank[path.join('\u0001')]);
    return isGoal ? await _withoutRepeats(cfg, goal, ordered) : ordered;
  }

  static final _listLine =
      RegExp(r'^\s*(?:[-*•·]|\d{1,2}[.)º])\s+(.+)$', multiLine: true);
  static final _headingLine =
      RegExp(r'^\s*([^\n:-][^\n:]{1,40}):\s*$', multiLine: true);

  /// The items of a list the user wrote in [text] ("- Lógica (6 ECTS)",
  /// "1. Make the hole"), without "Field: value" lines ("- Goal: 2000
  /// Elo", "- Deadline: [date]"), which describe the goal rather than
  /// part it. Empty when there is no such list.
  @visibleForTesting
  static List<String> userList(String text) => [
        for (final m in _listLine.allMatches(text))
          if (!RegExp(r'^[^:]{1,25}:').hasMatch(m.group(1)!.trim()))
            m.group(1)!.trim()
      ];

  /// The headings over the user's list in [text] ("1er cuatrimestre:"):
  /// often periods, whose parts are due one after another.
  @visibleForTesting
  static List<String> listHeadings(String text) => [
        for (final m in _headingLine.allMatches(text))
          // The app's own line before the user's words.
          if (m.group(1)!.trim() != 'The user wrote') m.group(1)!.trim()
      ];

  /// Deadlines for [metrics] whose branches wait for others
  /// ([Metric.needs]): each branch is due as late as it can be while what
  /// waits for it still has its share of the time before [deadline]. The
  /// work (minutes) along the longest chain of waiting branches fills the
  /// whole time from [today]; a branch nothing waits for is due at
  /// [deadline]. A task's own, earlier date stays. Waits in a circle are
  /// ignored.
  @visibleForTesting
  static List<Metric> needsDeadlines(
      DateTime today, DateTime deadline, List<Metric> metrics) {
    String key(String t) => Metric.branchKey(t);
    final work = <String, double>{};
    final needs = <String, Set<String>>{};
    for (final m in metrics) {
      final b = key(m.branch);
      final w = m.minutesForReps(0, m.target);
      work[b] = (work[b] ?? 0) + (w.isFinite && w > 0 ? w : 0);
      for (final n in m.needs) {
        if (key(n) != b) (needs[b] ??= {}).add(key(n));
      }
    }
    for (final e in needs.entries) {
      e.value.removeWhere((n) => !work.containsKey(n));
    }
    // Earliest finish along the chain: own work after what it waits for.
    final finish = <String, double>{};
    double finishOf(String b, Set<String> seen) {
      if (finish[b] case final f?) return f;
      if (!seen.add(b)) return 0; // a circle: stop
      var start = 0.0;
      for (final n in needs[b] ?? const <String>{}) {
        final f = finishOf(n, seen);
        if (f > start) start = f;
      }
      seen.remove(b);
      return finish[b] = start + (work[b] ?? 0);
    }

    final total =
        work.keys.fold(0.0, (a, b) => math.max(a, finishOf(b, <String>{})));
    // Latest finish: the goal's end, or before what waits for it starts.
    final latest = <String, double>{};
    double latestOf(String b, Set<String> seen) {
      if (latest[b] case final l?) return l;
      if (!seen.add(b)) return total;
      var end = total;
      for (final e in needs.entries) {
        if (!e.value.contains(b)) continue;
        final l = latestOf(e.key, seen) - (work[e.key] ?? 0);
        if (l < end) end = l;
      }
      seen.remove(b);
      return latest[b] = end;
    }

    final from = DateTime(today.year, today.month, today.day);
    final days = deadline.difference(from).inDays;
    return [
      for (final m in metrics)
        () {
          final share = total <= 0
              ? 1.0
              : (latestOf(key(m.branch), <String>{}) / total).clamp(0.0, 1.0);
          var due = from.add(Duration(days: (days * share).round()));
          if (due.isAfter(deadline)) due = deadline;
          // Its own date (the user's "course in January") stays.
          if (m.deadline.isBefore(deadline) && m.deadline.isBefore(due)) {
            due = m.deadline;
          }
          return m.copyWith(deadline: due);
        }(),
    ];
  }

  /// The split's `needs` ({"part": ["part it waits for"]}) cleaned: only
  /// names among [parts] (matched as [_partKey], kept as written in
  /// [parts]), never a part waiting for itself. Links that run in a circle
  /// (A waits for B, B for A) would lock both for ever: then none is kept,
  /// and the goal works as if nothing waited.
  @visibleForTesting
  static Map<String, List<String>> needsFrom(Object? raw, List<String> parts) {
    if (raw is! Map || parts.length < 2) return const {};
    final byKey = {for (final p in parts) _partKey(p): p};
    final out = <String, List<String>>{};
    for (final e in raw.entries) {
      final part = byKey[_partKey(e.key.toString())];
      final list = e.value is List ? e.value as List : [e.value];
      if (part == null) continue;
      final firsts = <String>[
        for (final n in list)
          if (byKey[_partKey(n.toString())] case final f?)
            if (f != part) f
      ].toSet().toList();
      if (firsts.isNotEmpty) out[part] = firsts;
    }
    final state = <String, int>{};
    bool circle(String k) {
      if (state[k] == 1) return true;
      if (state[k] == 2) return false;
      state[k] = 1;
      for (final n in out[k] ?? const <String>[]) {
        if (circle(n)) return true;
      }
      state[k] = 2;
      return false;
    }

    return out.keys.any(circle) ? const {} : out;
  }

  /// How many of the user's [list] items some of [parts] names: they share
  /// a word of 4 letters or more ("Lógica y Estructuras Discretas" and
  /// "Aprobar Lógica").
  @visibleForTesting
  static int listItemsUsed(List<String> list, List<String> parts) {
    Set<String> words(String s) => {
          for (final w in _partKey(s).split(' '))
            if (w.length >= 4 && !RegExp(r'^\d+$').hasMatch(w)) w
        };
    final partWords = parts.map(words).toList();
    return list
        .where((item) =>
            partWords.any((p) => p.intersection(words(item)).isNotEmpty))
        .length;
  }

  /// [leaves] in the tree's order: by the place of each part on their way
  /// down ([rankOf] a path from the top, null when unknown: kept last),
  /// first branch to the bottom, then the next.
  @visibleForTesting
  static List<BreakdownLeaf> treeOrder(
      List<BreakdownLeaf> leaves, int? Function(List<String> path) rankOf) {
    List<int> key(BreakdownLeaf l) {
      final path = [...l.above, l.title];
      return [
        for (var k = 1; k <= path.length; k++)
          rankOf(path.sublist(0, k)) ?? 1 << 20
      ];
    }

    final keys = {for (final l in leaves) l: key(l)};
    final indexed = leaves.indexed.toList()
      ..sort((x, y) {
        final a = keys[x.$2]!, b = keys[y.$2]!;
        for (var k = 0; k < a.length && k < b.length; k++) {
          if (a[k] != b[k]) return a[k].compareTo(b[k]);
        }
        if (a.length != b.length) return a.length.compareTo(b.length);
        return x.$1.compareTo(y.$1);
      });
    return [for (final e in indexed) e.$2];
  }

  /// The last check of a whole breakdown: the AI sees all bottom parts at
  /// once, which no split call does, and names repeats and busywork.
  static const _reviewSystemPrompt = '''
You are a coach. You get a goal and the numbered parts at the bottom of
its plan, each with the parts above it. Find the parts to remove: a part
that says the same as another one in other words (keep the clearest),
and a part that doesn't move the user towards the goal (planning the
days, timetables, keeping track, reminders, getting somewhere, checking a
time or a room), or is small paperwork done in minutes when its time
comes (booking or paying for an exam, comparing fees or dates, choosing a
test centre, reading instructions, handing in or submitting something).
The same part under different parts above (one for each subject of a
list) is not a repeat. Keep everything else. Return ONLY this JSON:
{"remove": [0]}
- remove: the numbers of the parts to remove, [] for none.
''';

  /// [leaves] without the parts the review call ([_reviewSystemPrompt])
  /// names as repeats or busywork. A failed call, or one that would remove
  /// half the parts or more, keeps them all.
  Future<List<BreakdownLeaf>> _withoutRepeats(
      UserConfig cfg, String goal, List<BreakdownLeaf> leaves) async {
    if (leaves.length < 4) return leaves;
    final list = [
      for (final (i, l) in leaves.indexed)
        '${i + 1}. ${[...l.above, l.title].join(' > ')}'
    ].join('\n');
    try {
      final (j, _) = await _askJson(cfg, '$goal\nParts:\n$list',
          systemPrompt: _reviewSystemPrompt, maxTokens: 256, what: 'review');
      final raw = j['remove'];
      final remove = {
        for (final n in raw is List ? raw : const [])
          if (n is num) n.toInt() - 1
      };
      final kept = [
        for (final (i, l) in leaves.indexed)
          if (!remove.contains(i)) l
      ];
      if (kept.length * 2 <= leaves.length) return leaves;
      return withoutLoneJoins(kept);
    } catch (e) {
      debugPrint('AiService: the breakdown review failed: $e');
      return leaves;
    }
  }

  /// [leaves] with every join left holding a single part taken out of
  /// their way down, so the part hangs straight from the join above.
  @visibleForTesting
  static List<BreakdownLeaf> withoutLoneJoins(List<BreakdownLeaf> leaves) {
    var ls = leaves;
    String keyOf(List<String> path, int k) => path.take(k + 1).join('\u0001');
    while (true) {
      final parts = <String, Set<String>>{};
      for (final l in ls) {
        final path = [...l.above, l.title];
        for (var k = 0; k < l.above.length; k++) {
          parts.putIfAbsent(keyOf(path, k), () => {}).add(path[k + 1]);
        }
      }
      final lone = parts.entries
          .where((e) => e.value.length < 2)
          .map((e) => e.key)
          .firstOrNull;
      if (lone == null) return ls;
      // A branch right under the goal that goes takes its one part's name:
      // what waits for it (Metric.needs) waits for that part now.
      final renamed = <String, String>{
        for (final l in ls)
          if (l.above.isNotEmpty && keyOf(l.above, 0) == lone)
            l.above.first: l.above.length > 1 ? l.above[1] : l.title
      };
      ls = [
        for (final l in ls)
          switch ([
            for (var k = 0; k < l.above.length; k++)
              if (keyOf(l.above, k) == lone) k
          ]) {
            [final k, ...] => (
                title: l.title,
                once: l.once,
                minutes: l.minutes,
                above: [...l.above]..removeAt(k),
                by: l.by,
                needs: l.needs
              ),
            _ => l,
          }
      ];
      if (renamed.isNotEmpty) {
        ls = [
          for (final l in ls)
            (
              title: l.title,
              once: l.once,
              minutes: l.minutes,
              above: l.above,
              by: l.by,
              needs: [for (final n in l.needs) renamed[n] ?? n]
            )
        ];
      }
    }
  }

  /// Asks whether [part] can be started now (see [_splitSystemPrompt]).
  /// Null when the answer is unusable, except for the [first] part, which
  /// throws. With [forceSplit] the user found the part too vague: its parts
  /// are kept even if the AI calls it doable.
  Future<_Split?> _split(
      UserConfig cfg, String goal, BreakdownLeaf part, String language,
      {required bool isGoal,
      required bool first,
      bool forceSplit = false,
      String? splitNote,
      List<String> others = const []}) async {
    final way = [...part.above, if (!isGoal) part.title].join(' > ');
    final prompt = '$goal\n'
        '${others.isEmpty ? '' : 'Other parts already in the plan (never repeat them): ${others.join('; ')}\n'}'
        '${way.isEmpty ? '' : 'Way down from the goal: $way\n'}'
        'Part: ${isGoal ? 'the goal itself' : part.title}\n'
        '${part.by == null ? '' : 'This part is due by ${part.by}.\n'}'
        '${isGoal && listHeadings(goal).length >= 2 ? 'The user put their list under the headings ${jsonEncode(listHeadings(goal))}. If these are periods one after another, give each part under an earlier one its "by" date: when that period ends.\n' : ''}'
        '${forceSplit ? '${splitNote ?? 'The user finds this part too vague: split it.'}\n' : ''}'
        '\n$language';
    try {
      final (j, _) = await _askJson(cfg, prompt,
          systemPrompt: _splitSystemPrompt, maxTokens: 512, what: 'split');
      final raw = j['parts'];
      final seen = <String>{};
      final parts = [
        for (final p in raw is List ? raw : const [])
          if (p != null &&
              p.toString().trim().isNotEmpty &&
              seen.add(p.toString().trim().toLowerCase()))
            p.toString().trim()
      ].take(_maxParts).toList();
      final minutes = j['minutes'] is num ? j['minutes'] as num : null;
      // A short one-time job is done as it is, whatever the AI says: split,
      // it only becomes clicks ("open the page", "copy the names").
      final short =
          j['once'] == true && minutes != null && minutes <= _maxOneTimeMinutes;
      final whole =
          !forceSplit && (j['actionable'] == true || (short && !isGoal));
      final byRaw = j['by'];
      final keep = whole ? const <String>[] : parts;
      return (
        once: j['once'] == true,
        minutes: minutes,
        parts: keep,
        // Only real dates, and only for parts it gave.
        by: <String, String>{
          if (byRaw is Map)
            for (final e in byRaw.entries)
              if (keep.contains(e.key.toString().trim()) &&
                  DateTime.tryParse(e.value.toString().trim()) != null)
                e.key.toString().trim(): e.value.toString().trim(),
        },
        fromUser: j['from_list'] == true,
        needs: needsFrom(j['needs'], keep),
      );
    } catch (e) {
      if (first) rethrow;
      debugPrint('AiService: could not split "${part.title}": $e');
      return null;
    }
  }

  /// The bottom parts of a breakdown as phase-2 branches: each its own
  /// branch, with itself as the one achievement, so its indicator's root
  /// ends in it.
  static List<Map<String, dynamic>> _leafBranches(List<BreakdownLeaf> leaves) =>
      [
        for (final l in leaves)
          {
            'area': l.title,
            'checkpoint': false,
            'achievements': [l.title],
            if (l.once) 'once': true,
            if (l.minutes != null && l.minutes! > 0) 'minutes': l.minutes,
            if (l.by != null) 'due': l.by,
          }
      ];

  /// Days from today until [branch]'s own date (`due`), when it has one
  /// that is after today and before [daysLeft]; [daysLeft] otherwise.
  static int _branchDays(Map<String, dynamic>? branch, int daysLeft,
      [DateTime? today]) {
    final due = DateTime.tryParse('${branch?['due'] ?? ''}');
    if (due == null) return daysLeft;
    final now = today ?? DateTime.now();
    final days = DateTime(due.year, due.month, due.day)
        .difference(DateTime(now.year, now.month, now.day))
        .inDays;
    return days > 0 && days < daysLeft ? days : daysLeft;
  }

  /// Gives each metric the parts above its breakdown leaf as its joins
  /// (`groups`, nearest first), so the tree draws the breakdown.
  static void _withGroups(
      List<Map<String, dynamic>> metrics, List<BreakdownLeaf> leaves) {
    for (final (i, m) in metrics.indexed) {
      final b = m['branch'] is num ? (m['branch'] as num).toInt() : i;
      m['groups'] = b >= 0 && b < leaves.length
          ? leaves[b].above.reversed.toList()
          : const <String>[];
      m['needs'] =
          b >= 0 && b < leaves.length ? leaves[b].needs : const <String>[];
    }
  }

  /// "Not for me" on a part: one other, easier way to get the same done.
  static const _otherWaySystemPrompt = '''
You are a coach. You get a goal and one part of the way to it that the
user doesn't want to do. Give one other way to get the same done, as easy
as it can be, in 2 to 6 words saying what to get or do; never a period of
time. Return ONLY this JSON: {"part": ""}
Use plain, everyday words anyone understands; no jargon or rare words.
Write it in the language the LANGUAGE line names.
''';

  /// The indicators that replace [metric] of [objective] when the user taps
  /// one of its parts in the tree: with [otherWay] ("Not for me") the part
  /// [title] becomes another way to get the same done, broken down as
  /// usual; otherwise ("Too vague") it is split into smaller parts. Each
  /// new indicator hangs where the part was (its joins, then the part
  /// itself when it was split). Throws when the AI gives nothing usable.
  Future<List<Metric>> redoPart({
    required Objective objective,
    required Metric metric,
    required String title,
    required bool otherWay,
    required UserConfig cfg,
    Locale? locale,
  }) async {
    final language = aiLanguageInstruction(aiLanguage(locale));
    final goal = _goalLines(objective);
    final above = metric.groups.reversed.toList();
    BreakdownLeaf part = (
      title: title,
      once: false,
      minutes: null,
      above: above,
      by: null,
      needs: metric.needs
    );
    if (otherWay) {
      final way = [...above, title].join(' > ');
      final (j, raw) = await _askJson(
          cfg, '$goal\nWay down from the goal: $way\n\n$language',
          systemPrompt: _otherWaySystemPrompt, maxTokens: 256, what: 'part');
      final other = j['part']?.toString().trim() ?? '';
      if (other.isEmpty || other.toLowerCase() == title.toLowerCase()) {
        throw AiParseException('No other way given', raw);
      }
      part = (
        title: other,
        once: false,
        minutes: null,
        above: above,
        by: null,
        needs: metric.needs
      );
    }
    final leaves = await _breakDown(cfg, goal, objective.name, language,
        start: part, forceSplit: !otherWay);
    if (!otherWay && leaves.length < 2) {
      throw AiParseException('The part was not split', title);
    }
    return _leafMetrics(cfg, goal, leaves, language, objective,
        deadline: metric.deadline);
  }

  /// A saved goal's whole tree made again as a breakdown (the tree's
  /// "Regenerate path"): the indicators that replace all of [objective]'s.
  /// Throws when the AI gives nothing usable.
  Future<List<Metric>> rebuildGoal({
    required Objective objective,
    required UserConfig cfg,
    Locale? locale,
  }) async {
    final language = aiLanguageInstruction(aiLanguage(locale));
    final goal = _goalLines(objective);
    final leaves = await _breakDown(cfg, goal, objective.name, language);
    final made = await _leafMetrics(cfg, goal, leaves, language, objective,
        deadline: objective.deadline);
    if (made.isEmpty) throw AiParseException('No usable indicators', goal);
    // Branches that wait for others are due before what waits for them.
    return made.any((m) => m.needs.isNotEmpty)
        ? needsDeadlines(DateTime.now(), objective.deadline, made)
        : made;
  }

  /// What the AI is told about a saved goal.
  static String _goalLines(Objective o) => '''
Goal: ${o.name}
Description: ${o.description.isEmpty ? 'None provided' : o.description}
Target: ${o.goal % 1 == 0 ? o.goal.toInt() : o.goal} ${o.unit}
Deadline: ${o.deadline.toIso8601String().substring(0, 10)}''';

  /// Phase 2 for the bottom parts [leaves] of a saved goal's breakdown:
  /// ready-to-save indicators (no id yet) of [objective], due by
  /// [deadline], hanging where their parts are.
  Future<List<Metric>> _leafMetrics(UserConfig cfg, String goal,
      List<BreakdownLeaf> leaves, String language, Objective objective,
      {required DateTime deadline}) async {
    final today = DateTime.now();
    final r = await _metricsFor(cfg, goal, _leafBranches(leaves), language,
        daysLeft: deadline.difference(today).inDays);
    _withGroups(r.metrics, leaves);
    applyDose(r.metrics, null, objective.deadline.difference(today).inDays);
    return [
      for (final map in r.metrics)
        if ((map['name']?.toString().trim() ?? '').isNotEmpty &&
            ((map['target'] as num?) ?? 0) > 0)
          splitLongRep(Metric(
            ObjectiveId: objective.id ?? 0,
            name: map['name'].toString().trim(),
            unit: map['unit']?.toString() ?? '',
            actionDescription: '',
            target: (map['target'] as num).toDouble(),
            startDate: today,
            // A part with its own, earlier date is due then.
            deadline: map['days'] is int
                ? DateTime(
                    today.year, today.month, today.day + (map['days'] as int))
                : deadline,
            timePerAction: switch (map['minutes_per_unit']) {
              final num m when m > 0 => m.toDouble(),
              _ => 30,
            },
            maxRepsPerDay: map['once_per_day'] == true ? 1 : null,
            learningRate: (map['learning_rate'] as num?)?.toDouble() ?? 0,
            milestones: map['milestones'] as List<Milestone>? ?? const [],
            groups: (map['groups'] as List?)?.cast<String>() ?? const [],
            needs: (map['needs'] as List?)?.cast<String>() ?? const [],
          )),
    ];
  }

  /// Phase 2 for one goal: one metric per branch of its path tree. [goal]
  /// describes it (name, target, deadline, the user's time). If the answer
  /// counts time ([_countsTime]), phase 2 is asked once more, told which
  /// ones; the retry is kept only when it no longer does. The metric maps
  /// come back parsed ([_parseMetric]), with their branch's checkpoint flag
  /// and milestones, together with the AI's dose and warning.
  Future<({List<Map<String, dynamic>> metrics, String dose, String warning})>
      _metricsFor(UserConfig cfg, String goal,
          List<Map<String, dynamic>> branches, String language,
          {int? daysLeft, DateTime? today}) async {
    final prompt = '$goal\nPath tree: ${jsonEncode(branches)}';
    Future<(Map<String, dynamic>, List<Map<String, dynamic>>)> ask(
        String note) async {
      final (m, raw) = await _askJson(cfg, '$prompt$note\n\n$language',
          systemPrompt: _indicatorsSystemPrompt,
          maxTokens: 4096,
          what: 'metric');
      if (m['metrics'] is! List) {
        throw AiParseException('"metrics" missing or not a list', raw);
      }
      final metrics = [
        for (final (i, x) in (m['metrics'] as List).indexed)
          _parseMetric(x, index: i, raw: raw),
      ];
      if (daysLeft != null) {
        for (final (i, x) in metrics.indexed) {
          final b = x['branch'] is num ? (x['branch'] as num).toInt() : i;
          final branch = b >= 0 && b < branches.length ? branches[b] : null;
          // A part with its own, earlier date is counted up to it.
          final days = _branchDays(branch, daysLeft, today);
          if (days < daysLeft) x['days'] = days;
          if (branch?['once'] != true) targetFromWeeks(x, days);
        }
      }
      return (m, metrics);
    }

    var (answer, metrics) = await ask('');
    final problems = _metricProblems(metrics, branches);
    if (problems.isNotEmpty) {
      try {
        final again = await ask('\n${problems.join('\n')}');
        if (again.$2.isNotEmpty &&
            !again.$2.any(_countsTime) &&
            _metricProblems(again.$2, branches).length < problems.length) {
          (answer, metrics) = again;
        }
      } catch (e) {
        debugPrint('AiService: asking for the indicators again failed: $e');
      }
    }
    _uniqueNames(metrics, branches);

    for (final (i, x) in metrics.indexed) {
      final bi = x['branch'] is num ? (x['branch'] as num).toInt() : i;
      x['checkpoint'] =
          bi >= 0 && bi < branches.length && branches[bi]['checkpoint'] == true;
      // A breakdown part is its indicator's one milestone, at the target:
      // the AI sometimes repeats it along the way.
      final achieved = bi >= 0 && bi < branches.length
          ? branches[bi]['achievements'] as List?
          : null;
      final target = (x['target'] as num?)?.toDouble() ?? 0;
      if (achieved != null && achieved.length == 1 && target > 0) {
        x['milestones'] = [
          Milestone(at: target, title: achieved.single.toString())
        ];
      }
    }
    _milestonesFromBranches(metrics, branches);
    return (
      metrics: metrics,
      dose: answer['dose']?.toString().trim() ?? '',
      warning: answer['warning']?.toString().trim() ?? '',
    );
  }

  /// What phase 2 got wrong in [metrics], one line per kind, to send back
  /// to the AI: units counting time ([_countsTime]), reps over
  /// [maxRepMinutes] (a whole subject or book instead of its topics or
  /// chapters), names used twice, and a job of over [maxRepMinutes]
  /// counted at less than half of what its branch's `minutes` says the
  /// whole of it takes ("Build walls": 1 × 120 min). Empty when there's
  /// nothing wrong.
  static List<String> _metricProblems(List<Map<String, dynamic>> metrics,
      [List<Map<String, dynamic>> branches = const []]) {
    String names(Iterable<Map<String, dynamic>> ms) =>
        jsonEncode([for (final m in ms) m['name']]);
    final timed = metrics.where(_countsTime);
    final short = [
      for (final (i, m) in metrics.indexed)
        if (m['once_per_day'] != true)
          if (switch (m['branch']) { final num b => b.toInt(), _ => i }
              case final b when b >= 0 && b < branches.length)
            if (branches[b]['minutes'] case final num whole
                when whole > maxRepMinutes &&
                    ((m['target'] as num?) ?? 0) *
                            ((m['minutes_per_unit'] as num?) ?? 0) *
                            2 <
                        whole)
              m
    ];
    // Done again and again (not "once" in the breakdown), yet counted once.
    final single = [
      for (final (i, m) in metrics.indexed)
        if (m['once_per_day'] != true && ((m['target'] as num?) ?? 0) <= 1)
          if (switch (m['branch']) { final num b => b.toInt(), _ => i }
              case final b when b >= 0 && b < branches.length)
            if (branches[b]['once'] != true) m
    ];
    final long = metrics.where((m) =>
        m['once_per_day'] != true &&
        isRepTooLong((m['minutes_per_unit'] as num?)?.toDouble() ?? 0));
    final seen = <String>{};
    final twice = metrics.where((m) => !seen.add(_nameKey(m)));
    return [
      if (timed.isNotEmpty)
        'Your last answer counted time spent in ${names(timed)}. Count what '
            'gets done instead.',
      if (long.isNotEmpty)
        'In ${names(long)} one unit takes over $maxRepMinutes minutes. Count '
            'smaller parts (topics, chapters) so one takes at most '
            '$maxRepMinutes minutes.',
      if (twice.isNotEmpty)
        'The names ${names(twice)} are used more than once. Give every '
            'indicator its own name, saying what its branch covers.',
      if (short.isNotEmpty)
        'In ${names(short)} target × minutes_per_unit is far below the '
            'branch\'s "minutes" for the whole job. Count all of it, in '
            'pieces of at most $maxRepMinutes minutes.',
      if (single.isNotEmpty)
        'In ${names(single)} the target is 1, but the branch is done again '
            'and again: count how many times until the deadline.',
    ];
  }

  /// A repeated metric's target worked out in code, as the user asked (the
  /// AI miscounts when it multiplies): times a week (`per_week`) × weeks
  /// until the deadline × units each time (`each`), rounded up. Left as the
  /// AI gave it for a daily habit (its target becomes the days, see
  /// [applyDose]) or when either number is missing.
  @visibleForTesting
  static void targetFromWeeks(Map<String, dynamic> m, int daysLeft) {
    final perWeek = m['per_week'];
    final each = m['each'];
    if (m['once_per_day'] == true ||
        daysLeft <= 0 ||
        perWeek is! num ||
        each is! num ||
        perWeek <= 0 ||
        each <= 0) {
      return;
    }
    final target = (perWeek.clamp(0, 21) * daysLeft / 7 * each).ceilToDouble();
    if (target > 0) m['target'] = target;
  }

  static String _nameKey(Map<String, dynamic> m) =>
      (m['name']?.toString() ?? '').trim().toLowerCase();

  /// Names still used twice after phase 2 get their branch's area after
  /// them ("Study one subject · Year 1"), so the steps of a goal can be
  /// told apart.
  static void _uniqueNames(
      List<Map<String, dynamic>> metrics, List<Map<String, dynamic>> branches) {
    final count = <String, int>{};
    for (final m in metrics) {
      count.update(_nameKey(m), (n) => n + 1, ifAbsent: () => 1);
    }
    for (final (i, m) in metrics.indexed) {
      if ((count[_nameKey(m)] ?? 0) < 2) continue;
      final b = m['branch'] is num ? (m['branch'] as num).toInt() : i;
      final area = b >= 0 && b < branches.length
          ? branches[b]['area']?.toString() ?? ''
          : '';
      final name = m['name']?.toString().trim() ?? '';
      m['name'] = area.isEmpty ? '$name ${i + 1}' : '$name · $area';
    }
  }

  /// A metric the AI left without milestones gets its branch's achievements
  /// (by `branch`, else by position), spread evenly up to its target.
  static void _milestonesFromBranches(
      List<Map<String, dynamic>> metrics, List<Map<String, dynamic>> branches) {
    for (final (i, m) in metrics.indexed) {
      final have = m['milestones'];
      if (have is List && have.isNotEmpty) continue;
      final b = m['branch'] is num ? (m['branch'] as num).toInt() : i;
      final target = (m['target'] as num?)?.toDouble() ?? 0;
      if (b < 0 || b >= branches.length || target <= 0) continue;
      final titles = branches[b]['achievements'] as List<String>;
      m['milestones'] = Milestone.listFrom([
        for (final (k, t) in titles.indexed)
          {'at': (target * (k + 1) / titles.length).ceil(), 'title': t}
      ], target: target);
    }
  }

  static const _milestonesSystemPrompt = '''
You are a coach. The user has a goal and its indicators (repeatable actions
with a target count). For each indicator, give its milestones, as many as
its way really has: what the user has got after doing that many units.
Return ONLY this JSON:
{"indicators": [{"id": 0, "milestones": [{"at": 0, "title": ""}]}]}
- id: the indicator's id, as given.
- at: units done when it is reached; ascending, the last one equal to the
  target.
- title: the achievement, in a few words.
$_achievementRule
Milestones already passed are fine. Write the titles in the language the
LANGUAGE line names.
''';

  /// Milestones for an existing goal's indicators (see [Metric.milestones]),
  /// by metric id, each list within its indicator's target. Indicators the
  /// AI skips or gets wrong are left out; an answer with none usable fails.
  Future<Map<int, List<Milestone>>> generateMilestones({
    required Objective objective,
    required UserConfig cfg,
    Locale? locale,
  }) async {
    final metrics = [
      for (final m in objective.metrics)
        if (m.id != null) m
    ];
    // Plain numbers: the prompt is not shown, so no locale decimal mark.
    String formatDecimal(double v) =>
        v == v.roundToDouble() ? v.toInt().toString() : v.toStringAsFixed(1);
    final prompt = '''
Goal: ${objective.name}
Description: ${objective.description.isEmpty ? 'None provided' : objective.description}
Deadline: ${objective.deadline.toIso8601String().substring(0, 10)}
Indicators:
${[
      for (final m in metrics)
        '- id ${m.id}: "${m.name}", target ${formatDecimal(m.target)} '
            '${m.unit}, done so far ${formatDecimal(m.current)}'
    ].join('\n')}

${aiLanguageInstruction(aiLanguage(locale))}
''';
    final byId = {for (final m in metrics) m.id!: m};
    Future<Map<int, List<Milestone>>> ask(String prompt) async {
      final raw = await callModel(cfg, prompt,
          systemPrompt: _milestonesSystemPrompt, maxTokens: 4096);
      final Object? data;
      try {
        data = jsonDecode(_stripMarkdownFences(raw));
      } catch (e) {
        throw AiParseException('Invalid JSON in milestones response', raw);
      }
      final items = data is Map ? data['indicators'] : null;
      if (items is! List) {
        throw AiParseException('"indicators" missing or not a list', raw);
      }
      final out = <int, List<Milestone>>{};
      for (final item in items) {
        if (item is! Map) continue;
        final id = item['id'];
        final m = byId[id is num ? id.toInt() : int.tryParse('$id')];
        if (m == null) continue;
        final list = Milestone.listFrom(item['milestones'], target: m.target);
        if (list.isNotEmpty) out[m.id!] = list;
      }
      if (out.isEmpty) {
        throw AiParseException('No usable milestones in the answer', raw);
      }
      return out;
    }

    final out = await ask(prompt);
    List<String> periods(Map<int, List<Milestone>> found) => [
          for (final list in found.values)
            for (final s in list)
              if (namesPeriod(s.title)) s.title
        ];
    return _withoutPeriods(out, periods(out), periods,
        (titles) => ask('$prompt\n${_periodRetry(titles)}'));
  }

  /// The line added to a prompt asked again because of [titles].
  static String _periodRetry(List<String> titles) =>
      'Your last answer named periods of time, not what is achieved: '
      '${titles.map((t) => '"$t"').join(', ')}. Name what the user knows, '
      'can do or has instead, unless the goal itself demands that period.';

  /// [first] when none of its titles names a period ([found] empty);
  /// otherwise the answer to [askAgain], when it names fewer. Periods the AI
  /// keeps are taken as required by the goal. A failed retry keeps [first].
  static Future<T> _withoutPeriods<T>(
      T first,
      List<String> found,
      List<String> Function(T) periods,
      Future<T> Function(List<String>) askAgain) async {
    if (found.isEmpty) return first;
    try {
      final again = await askAgain(found);
      return periods(again).length < found.length ? again : first;
    } catch (_) {
      return first;
    }
  }

  static const _groupsSystemPrompt = '''
You are a coach. A goal is reached through its indicators. Draw it as roots
that keep joining until they make the goal: indicators that build the same
part of the goal join into one join, the thing the user knows, can do or
has once all of them are done ("Maths foundations", "Ready for the exams").
Joins can join into bigger joins; the biggest ones join the goal.
Return ONLY this JSON:
{"joins": [{"title": "", "indicators": [0], "into": ""}]}
- title: what the user has or can do then, in a few words.
- indicators: ids of the indicators that join here, as given. Each
  indicator in one join at most.
- into: the title of the bigger join this one joins, or "" for the goal.
- Every join gathers at least 2 indicators or joins. Never one join with
  everything: that is the goal itself.
- Group by what is learnt or achieved (subject areas, skills), never by
  a period of time (semester, year, month, week) unless the goal itself
  demands that period.
Write the titles in the language the LANGUAGE line names.
''';

  /// The joins of the goal tree (see [Metric.groups]) for every indicator
  /// of [objective] with an id, nearest join first; an empty list means
  /// straight to the goal. Code keeps the answer sound: unknown ids and
  /// "into" titles are ignored, loops are cut, and a join with fewer than
  /// two parts (or the only one under the goal) is dissolved into the one
  /// above it. An answer with no join left fails.
  Future<Map<int, List<String>>> generateGroups({
    required Objective objective,
    required UserConfig cfg,
    Locale? locale,
  }) async {
    final metrics = [
      for (final m in objective.metrics)
        if (m.id != null) m
    ];
    final prompt = '''
Goal: ${objective.name}
Description: ${objective.description.isEmpty ? 'None provided' : objective.description}
Indicators:
${[for (final m in metrics) '- id ${m.id}: "${m.name}" (${m.unit})'].join('\n')}

${aiLanguageInstruction(aiLanguage(locale))}
''';
    Future<Map<int, List<String>>> ask(String prompt) async {
      final raw = await callModel(cfg, prompt,
          systemPrompt: _groupsSystemPrompt, maxTokens: 2048);
      final Object? data;
      try {
        data = jsonDecode(_stripMarkdownFences(raw));
      } catch (e) {
        throw AiParseException('Invalid JSON in joins response', raw);
      }
      final items = data is Map ? data['joins'] : null;
      if (items is! List) {
        throw AiParseException('"joins" missing or not a list', raw);
      }
      final out = groupsFromJoins(metrics.map((m) => m.id!).toList(), items);
      if (out.values.every((g) => g.isEmpty)) {
        throw AiParseException('No usable joins in the answer', raw);
      }
      return out;
    }

    final out = await ask(prompt);
    List<String> periods(Map<int, List<String>> found) => {
          for (final list in found.values)
            for (final t in list)
              if (namesPeriod(t)) t
        }.toList();
    return _withoutPeriods(out, periods(out), periods,
        (titles) => ask('$prompt\n${_periodRetry(titles)}'));
  }

  /// [generateGroups]' checks, apart from the call: each id in [ids] with
  /// its chain of joins from the AI's [items], nearest first.
  @visibleForTesting
  static Map<int, List<String>> groupsFromJoins(
      List<int> ids, List<Object?> items) {
    String key(String t) => t.trim().toLowerCase();
    final title = <String, String>{}; // key → title as written
    final into = <String, String?>{}; // key → parent key (null: the goal)
    final joinOf = <int, String>{}; // indicator id → join key
    for (final item in items) {
      if (item is! Map) continue;
      final t = item['title']?.toString().trim() ?? '';
      if (t.isEmpty || title.containsKey(key(t))) continue;
      title[key(t)] = t;
      final up = item['into']?.toString().trim() ?? '';
      into[key(t)] = up.isEmpty ? null : key(up);
      final list = item['indicators'];
      for (final i in list is List ? list : const []) {
        final id = i is num ? i.toInt() : int.tryParse('$i');
        if (id != null && ids.contains(id)) {
          joinOf.putIfAbsent(id, () => key(t));
        }
      }
    }
    // Unknown parents join the goal; a loop is cut where it closes.
    for (final k in into.keys.toList()) {
      if (!title.containsKey(into[k])) into[k] = null;
    }
    for (final k in into.keys) {
      final seen = {k};
      for (var p = into[k]; p != null; p = into[p]) {
        if (!seen.add(p)) {
          into[k] = null;
          break;
        }
      }
    }
    // Dissolve joins with fewer than two parts, and a lone join under the
    // goal, until none is left: their parts move up a level.
    while (true) {
      // Indicators in no join are parts of the goal (key null).
      final parts = <String?, int>{null: ids.length - joinOf.length};
      for (final j in joinOf.values) {
        parts[j] = (parts[j] ?? 0) + 1;
      }
      for (final e in into.entries) {
        parts[e.value] = (parts[e.value] ?? 0) + 1;
      }
      final weak = into.keys.firstWhere(
          (k) => (parts[k] ?? 0) < 2 || (into[k] == null && parts[null] == 1),
          orElse: () => '');
      if (weak.isEmpty) break;
      final up = into.remove(weak);
      title.remove(weak);
      for (final k in into.keys) {
        if (into[k] == weak) into[k] = up;
      }
      for (final id in joinOf.keys.toList()) {
        if (joinOf[id] != weak) continue;
        if (up == null) {
          joinOf.remove(id);
        } else {
          joinOf[id] = up;
        }
      }
    }
    return {
      for (final id in ids)
        id: [
          for (String? k = joinOf[id]; k != null; k = into[k]) title[k]!,
        ],
    };
  }

  /// A suggested metric whose rep is over 2 hours, split into more, shorter
  /// reps with the same total work -- see `splitLongRep`.
  static Map<String, dynamic> _splitLongRepMap(Map<String, dynamic> m) {
    final minutes = (m['minutes_per_unit'] as num?)?.toDouble();
    if (minutes == null || !isRepTooLong(minutes)) return m;
    final parts = repSplitParts(minutes);
    final target = (m['target'] as num?)?.toDouble();
    final maxPerDay = (m['max_reps_per_day'] as num?)?.toDouble();
    return m
      ..['minutes_per_unit'] = minutes / parts
      ..['target'] = target == null ? null : target * parts
      ..['max_reps_per_day'] = maxPerDay == null ? null : maxPerDay * parts
      ..['milestones'] = [
        for (final s in (m['milestones'] as List<Milestone>? ?? const []))
          s.scaled(parts.toDouble())
      ]
      ..['unit'] = splitUnit('${m['unit'] ?? ''}', parts);
  }

  /// FIX (cycle #19): this used to be a bare `Map<String, dynamic>.from(e as
  /// Map)` with no try/catch, so a metrics entry that isn't a Map at all (or
  /// has a quoted-string `target`/`minutes_per_unit`, a common LLM quirk
  /// despite the schema asking for numbers) threw a raw, uncaught `TypeError`
  /// straight out of `generateIndicators` -- which then propagated to
  /// `objective_form_screen.dart`'s draft-mapping and fell through
  /// `describeError`'s generic English fallback instead of the clean,
  /// localized message every other malformed-AI-response path already gets.
  /// Mirrors `_parseBlock`'s per-item try/catch above.
  static Map<String, dynamic> _parseMetric(
    dynamic m, {
    required int index,
    required String raw,
  }) {
    try {
      final map = Map<String, dynamic>.from(m as Map);
      if (map['target'] != null && map['target'] is! num) {
        throw const FormatException('"target" must be a number');
      }
      if (map['minutes_per_unit'] != null && map['minutes_per_unit'] is! num) {
        throw const FormatException('"minutes_per_unit" must be a number');
      }
      // Unusable milestones are dropped; they never fail the metric.
      map['milestones'] = Milestone.listFrom(map['milestones'],
          target: (map['target'] as num?)?.toDouble());
      return map;
    } catch (e) {
      throw AiParseException('Metric $index is malformed: $e', raw);
    }
  }

  // ── Objective builder ──────────────────────────────────────────────────────

  /// Phase 1 of [generateObjectives]: each goal the user wrote, without its
  /// breakdown (each goal is broken down on its own, see [_breakDown]).
  static const _objectivesSystemPrompt = '''
You are a coach. The user writes one or more goals. Turn EACH goal they
wrote into one objective; never invent goals or merge two into one. A goal
written as one sentence stays one goal, even with "and" in it ("Move to
Germany and find a job there" is ONE goal, its parts come later). Return
ONLY this JSON:
{"objectives": [{"name": "", "description": "", "text": "", "unit": "", "goal": 0, "deadline": "YYYY-MM-DD", "in_order": false}]}
- name: short; description: why it matters, one sentence.
- text: everything the user wrote about this goal, copied word for word
  (their lists, order, numbers, where they start, resources), even when
  it is only one line.
- unit and goal: what reaching the goal is measured in and the number to
  reach ("kg" 72, "Elo" 2000, "subjects passed" 6, "exam passed" 1);
  never hours, sessions or days of work.
- deadline: the user's date, or a realistic one after today.
- in_order: true only when the parts must be done one after another:
  the user says so ("in this order", "first ... then") or each step
  needs the one before (walls before painting them). False for things
  done side by side (subjects, skills, habits).
Text in brackets like [date] or [your level] is a blank the user left
empty: never use it as a value; pick a realistic one instead.
Write the texts, the unit too, in the language the LANGUAGE line names.
''';

  /// The lines of the user's [text] that phase 1 made into more than one
  /// goal, as notes for asking again: goals are matched to the one line
  /// that holds their copied `text`. Goals spread over several lines (a
  /// heading with its list) match none and are left alone.
  @visibleForTesting
  static List<String> splitLines(
      String text, List<Map<String, dynamic>> goals) {
    final lines = [
      for (final l in text.split('\n'))
        if (_partKey(l).isNotEmpty) l.trim()
    ];
    final keys = [for (final l in lines) _partKey(l)];
    final byLine = <int, List<String>>{};
    for (final g in goals) {
      final own = _partKey(g['text']?.toString() ?? '');
      if (own.isEmpty) continue;
      final i = keys.indexWhere((k) => k.contains(own));
      if (i >= 0) {
        byLine.putIfAbsent(i, () => []).add(g['name'].toString().trim());
      }
    }
    return [
      for (final MapEntry(key: i, value: names) in byLine.entries)
        if (names.length > 1)
          'Your last answer made ${jsonEncode(names)} out of the one line '
              '"${lines[i]}". If that line is one goal, make it one '
              'objective.'
    ];
  }

  /// Turns free text with one or more goals into ready-to-save objectives,
  /// each with its metrics (`ObjectiveId` 0 until saved). A deadline that's
  /// missing, unreadable or not after today becomes 90 days from now; a
  /// step-by-step objective's metrics get their deadlines split by
  /// `splitStepDeadlines`. Metrics without a name or a positive target are
  /// dropped, and so is an objective left with none.
  Future<List<Objective>> generateObjectives({
    required String text,
    required UserConfig cfg,
    DateTime? now,
    // The app's active locale; the objectives come back in its language.
    Locale? locale,
    // See _metricContext.
    int? spareMinutesPerDay,
    List<String> otherGoals = const [],
  }) async {
    final today = now ?? DateTime.now();
    final context = _metricContext(
        spareMinutesPerDay: spareMinutesPerDay, otherGoals: otherGoals);
    final todayLine = 'Today is ${today.toIso8601String().substring(0, 10)}.';
    final contextLines = context.isEmpty ? '' : '$context\n\n';
    final language = aiLanguageInstruction(aiLanguage(locale));

    // Phase 1: each goal the user wrote.
    Future<(List<Map<String, dynamic>>, String)> askGoals(String note) async {
      final (paths, raw) = await _askJson(
          cfg, '$todayLine\n\nMy goals:\n$text\n\n$note$contextLines$language',
          systemPrompt: _objectivesSystemPrompt,
          maxTokens: 2048,
          what: 'objectives');
      if (paths['objectives'] is! List) {
        throw AiParseException('"objectives" missing or not a list', raw);
      }
      final named = <Map<String, dynamic>>[];
      for (final (i, o) in (paths['objectives'] as List).indexed) {
        if (o is! Map || (o['name']?.toString().trim() ?? '').isEmpty) {
          debugPrint('AiService: skipping objective $i without a name');
          continue;
        }
        named.add(Map<String, dynamic>.from(o));
      }
      if (named.isEmpty) {
        throw AiParseException('No objective with a name', raw);
      }
      return (named, raw);
    }

    var (named, raw) = await askGoals('');
    // Two goals copied from one line ("Move to Germany and find a job")
    // are asked once more, to be one goal if that line is one.
    final split = splitLines(text, named);
    if (split.isNotEmpty) {
      try {
        (named, raw) = await askGoals('${split.join('\n')}\n\n');
      } catch (e) {
        debugPrint('AiService: asking for the goals again failed: $e');
      }
    }

    // Then each goal on its own, in parallel: its breakdown and its
    // indicators, in small prompts. A goal that fails is left out; if all
    // fail, the first error is the answer.
    final errors = <Object>[];
    Future<Map<String, dynamic>?> pathOf(Map<String, dynamic> g) async {
      try {
        final own = g['text']?.toString().trim() ?? '';
        final goal = '$todayLine\nGoal: ${g['name']}\n'
            'Description: ${g['description'] ?? ''}\n'
            '${own.isEmpty ? '' : 'The user wrote:\n$own\n'}'
            'Target: ${g['goal'] ?? ''} ${g['unit'] ?? ''}\n'
            'Deadline: ${g['deadline'] ?? ''}\n$context';
        final leaves =
            await _breakDown(cfg, goal, g['name'].toString().trim(), language);
        // Same deadline rule as below: missing or past is 90 days.
        final day = DateTime(today.year, today.month, today.day);
        final due = DateTime.tryParse(g['deadline']?.toString() ?? '');
        final daysLeft = due == null || !due.isAfter(day)
            ? 90
            : DateTime(due.year, due.month, due.day).difference(day).inDays;
        final r = await _metricsFor(cfg, goal, _leafBranches(leaves), language,
            daysLeft: daysLeft, today: today);
        _withGroups(r.metrics, leaves);
        return {
          ...g,
          'metrics': r.metrics,
          'dose': r.dose,
          'warning': r.warning,
        };
      } catch (e) {
        debugPrint('AiService: no path for "${g['name']}": $e');
        errors.add(e);
        return null;
      }
    }

    final goals = [
      for (final g in await Future.wait(named.map(pathOf)))
        if (g != null) g
    ];
    if (goals.isEmpty && errors.isNotEmpty) throw errors.first;
    final data = {'objectives': goals};

    final day = DateTime(today.year, today.month, today.day);
    final result = <Objective>[];
    for (final (i, o) in (data['objectives'] as List).indexed) {
      // One botched goal doesn't throw away the others (like malformed
      // metrics and events); only an answer with none left fails, below.
      if (o is! Map || (o['name']?.toString().trim() ?? '').isEmpty) {
        debugPrint('AiService: skipping malformed objective $i');
        continue;
      }
      var deadline = DateTime.tryParse(o['deadline']?.toString() ?? '');
      deadline = deadline == null
          ? null
          : DateTime(deadline.year, deadline.month, deadline.day);
      if (deadline == null || !deadline.isAfter(day)) {
        deadline = DateTime(day.year, day.month, day.day + 90);
      }

      // Already parsed, with milestones, by _metricsFor. No dose to scale
      // to: the work is what the path tree takes.
      final maps = (o['metrics'] as List).cast<Map<String, dynamic>>();
      applyDose(maps, null, deadline.difference(day).inDays);
      // Done in order when the user's words say so (phase 1's in_order):
      // the steps follow the tree, first branch to the bottom, then the
      // next. Otherwise every part can be worked on at once.
      final inOrder = o['in_order'] == true;
      if (inOrder) {
        int branchOf(Map<String, dynamic> m) =>
            m['branch'] is num ? (m['branch'] as num).toInt() : 1 << 20;
        final sorted = maps.indexed.toList()
          ..sort((a, b) {
            final c = branchOf(a.$2) - branchOf(b.$2);
            return c != 0 ? c : a.$1 - b.$1;
          });
        maps.setAll(0, [for (final e in sorted) e.$2]);
      }
      final metrics = <Metric>[];
      for (final map in maps) {
        final name = map['name']?.toString().trim() ?? '';
        final target = (map['target'] as num?)?.toDouble() ?? 0;
        if (name.isEmpty || target <= 0) continue;
        final minutes = (map['minutes_per_unit'] as num?)?.toDouble() ?? 30;
        // A rep over 2 hours becomes more, shorter reps.
        metrics.add(splitLongRep(Metric(
          ObjectiveId: 0,
          name: name,
          unit: map['unit']?.toString() ?? '',
          actionDescription: '',
          target: target,
          startDate: today,
          // A part with its own, earlier date is due then.
          deadline: map['days'] is int
              ? DateTime(day.year, day.month, day.day + (map['days'] as int))
              : deadline,
          timePerAction: minutes > 0 ? minutes : 30,
          maxRepsPerDay: map['once_per_day'] == true ? 1 : null,
          learningRate: (map['learning_rate'] as num?)?.toDouble() ?? 0,
          milestones: map['milestones'] as List<Milestone>? ?? const [],
          groups: (map['groups'] as List?)?.cast<String>() ?? const [],
          needs: (map['needs'] as List?)?.cast<String>() ?? const [],
        )));
      }
      if (metrics.isEmpty) continue;

      final sequential = inOrder && metrics.length > 1;
      final waits = metrics.any((m) => m.needs.isNotEmpty);
      final stepped = waits
          ? needsDeadlines(today, deadline, metrics)
          : sequential
              ? () {
                  final deadlines = splitStepDeadlines(today, deadline!, [
                    for (final m in metrics) m.minutesForReps(0, m.target),
                  ]);
                  // A step with its own date (the user's "course in January")
                  // keeps it; the others get their share of the time, never
                  // before the step ahead of them.
                  final out = <Metric>[];
                  for (var k = 0; k < metrics.length; k++) {
                    final own = metrics[k].deadline.isBefore(deadline)
                        ? metrics[k].deadline
                        : null;
                    var due = own ?? deadlines[k];
                    if (out.isNotEmpty && due.isBefore(out.last.deadline)) {
                      due = out.last.deadline;
                    }
                    out.add(metrics[k].copyWith(deadline: due));
                  }
                  return out;
                }()
              : metrics;

      final goal = (o['goal'] as num?)?.toDouble();
      // Why these metrics are enough (and whether the deadline is too
      // tight) stays with the objective, for the user to read.
      // The user's own words too, so "Regenerate path" still sees their
      // lists and numbers (it reads the description).
      final own = o['text']?.toString().trim() ?? '';
      final description = [
        for (final key in ['description'])
          if ((o[key]?.toString().trim() ?? '').isNotEmpty)
            o[key].toString().trim(),
        if (own.isNotEmpty &&
            _partKey(own) != _partKey(o['name'].toString()) &&
            !_partKey(o['description']?.toString() ?? '')
                .contains(_partKey(own)))
          own,
        for (final key in ['dose'])
          if ((o[key]?.toString().trim() ?? '').isNotEmpty)
            o[key].toString().trim(),
        if ((o['warning']?.toString().trim() ?? '').isNotEmpty)
          '⚠️ ${o['warning'].toString().trim()}',
      ].join('\n\n');
      result.add(Objective(
        name: o['name'].toString().trim(),
        description: description,
        unit: o['unit']?.toString().trim() ?? '',
        goal: goal != null && goal > 0 ? goal : 1,
        deadline: deadline,
        sequential: sequential,
        metrics: stepped,
      ));
    }
    if (result.isEmpty && (data['objectives'] as List).isNotEmpty) {
      throw AiParseException('Every objective is malformed', raw);
    }
    return result;
  }

  // ── Prompt builders ────────────────────────────────────────────────────────

  static String _buildGeneratePrompt(Map<String, dynamic> ctx) {
    final userNote = (ctx['user_prompt'] as String? ?? '').trim();
    final restriction =
        userNote.isNotEmpty ? '\nUSER RESTRICTIONS: $userNote\n' : '';
    return 'Generate a day plan for ${ctx['weekday']} ${ctx['target_date']}.'
        '$restriction\n${_languageLine(ctx)}\nCONTEXT:\n${jsonEncode(ctx)}';
  }

  /// The LANGUAGE instruction for a plan prompt, from the context's
  /// `language` (see `AiContextBuilder.buildContext`); English if missing.
  static String _languageLine(Map<String, dynamic> ctx) {
    final lang = ctx['language'];
    return aiLanguageInstruction(lang is Map && lang['name'] is String
        ? {'code': '${lang['code']}', 'name': lang['name'] as String}
        : aiLanguage(null));
  }

  static String _buildAdjustPrompt(
    DayPlan plan,
    String userRequest,
    Map<String, dynamic> ctx,
  ) {
    final currentTime = ctx['current_time'] as String? ?? '';
    final isToday = ctx['is_today'] as bool? ?? false;

    // The same fields the AI is asked to return, so it can hand each block
    // back as what it is instead of guessing its kind and indicator again.
    final indicatorIds = <int, String>{
      for (final s in (ctx['indicator_sessions'] as List? ?? const []))
        if ((s as Map)['metric_id'] is int)
          s['metric_id'] as int: s['indicator_id'].toString(),
    };
    final existingBlocks = plan.blocks.map((b) => {
          'start': _formatTime(b.start),
          'end': _formatTime(b.end),
          'kind': b.origin,
          if (b.metricId != null && indicatorIds.containsKey(b.metricId))
            'indicator_id': indicatorIds[b.metricId],
          if (b.reps != null) 'reps': b.reps,
          'action': b.action.name,
          'description': b.description,
          'priority': b.priority,
          'is_free': b.isFree,
          if (b.isDone) 'is_done': true,
        });

    final replanNote = isToday && currentTime.isNotEmpty
        ? '\nIMPORTANT: Current time is $currentTime. Blocks with '
            '"is_done": true are already done — keep them unchanged. Nothing '
            'new may start before $currentTime; any other block that starts '
            'before it must move to $currentTime or later.\n'
        : '';

    return 'USER REQUEST: $userRequest'
        '$replanNote'
        '\nCURRENT PLAN:\n${jsonEncode(existingBlocks.toList())}'
        '\nCONTEXT:\n${jsonEncode(ctx)}'
        '\nApply the change respecting all rules. The USER REQUEST overrides '
        'the rules against new or filler blocks: it may add, move or remove '
        'blocks (a new commitment it names gets "kind": "fixed"). '
        'Return the COMPLETE updated plan.'
        '\n${_languageLine(ctx)}';
  }

  // ── AI dispatch with retry + timeout ──────────────────────────────────────

  /// At most this many AI calls go out at once; the rest wait here, in the
  /// app, before their timeout starts. Several goals broken down in
  /// parallel make dozens of calls, and the server runs only a few at a
  /// time (AI_CLI_CONCURRENCY, 6): calls waiting in the server's line ran
  /// out of time and their goals were dropped, so of six goals one came
  /// back.
  static const maxCallsAtOnce = 4;
  static int _callsRunning = 0;
  static final _callsWaiting = Queue<Completer<void>>();

  Future<String> _callWithRetry(UserConfig cfg, String prompt,
      {String? systemPrompt,
      int? maxTokens,
      List<AiImage> images = const []}) async {
    if (_callsRunning >= maxCallsAtOnce) {
      final turn = Completer<void>();
      _callsWaiting.add(turn);
      await turn.future;
    } else {
      _callsRunning++;
    }
    try {
      return await withRetry(
        () => _callAi(cfg, prompt,
                systemPrompt: systemPrompt,
                maxTokens: maxTokens,
                images: images)
            .timeout(
          _timeout,
          onTimeout: () => throw TimeoutException(
            'AI request timed out after ${_timeout.inSeconds}s',
          ),
        ),
      );
    } finally {
      // The slot passes straight to the next call waiting, if any.
      if (_callsWaiting.isNotEmpty) {
        _callsWaiting.removeFirst().complete();
      } else {
        _callsRunning--;
      }
    }
  }

  Future<String> _callAi(UserConfig cfg, String prompt,
      {String? systemPrompt,
      int? maxTokens,
      List<AiImage> images = const []}) async {
    switch (await getAiMode()) {
      case AiMode.none:
        throw const AiDisabledException();
      case AiMode.duastella:
        return _duaStella.complete(
          systemPrompt: systemPrompt ?? _systemPrompt,
          userPrompt: prompt,
          model: '',
          apiKey: '',
          maxTokens: maxTokens ?? _maxTokens,
          images: images,
        );
      case AiMode.ownKey:
        break;
    }
    final key = await _keyStore.load(cfg.aiProvider);
    if (key == null || key.isEmpty) {
      throw MissingApiKeyException(cfg.aiProvider);
    }

    final provider = _providers[cfg.aiProvider];
    if (provider == null) {
      throw UnsupportedError('No provider registered for ${cfg.aiProvider}');
    }

    return provider.complete(
      systemPrompt: systemPrompt ?? _systemPrompt,
      userPrompt: prompt,
      model: cfg.aiModel,
      apiKey: key,
      maxTokens: maxTokens ?? _maxTokens,
      images: images,
    );
  }

  // ── Response parser ────────────────────────────────────────────────────────

  static DayPlan _parseResponse(
    String raw,
    Map<String, dynamic> ctx,
    UserConfig cfg,
  ) {
    // Times after midnight are the end of the day when [cfg]'s usable
    // hours run past it.
    TimeUtils.useConfig(cfg);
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

    final metricIds = <String, int>{
      for (final s in (ctx['indicator_sessions'] as List? ?? const []))
        if ((s as Map)['metric_id'] is int)
          s['indicator_id'].toString(): s['metric_id'] as int,
    };
    final rawBlocks = (data['blocks'] as List)
        .asMap()
        .entries
        .map((e) =>
            _parseBlock(e.value, index: e.key, raw: raw, metricIds: metricIds))
        .toList()
      ..sort(_compareByStart);

    final (restored, fixedBlockWarnings) = _restoreFixedBlocks(rawBlocks, ctx);
    final (blocks, sessionWarnings, unplaced) =
        _enforceIndicatorSessions(restored, ctx);

    final warnings = _validatePlan(blocks, ctx, cfg)
      ..addAll(fixedBlockWarnings)
      ..addAll(sessionWarnings);

    final breakdown = ctx['daily_process'] is Map
        ? PlanBreakdown.fromJson(
                (ctx['daily_process'] as Map).cast<String, dynamic>())
            .withUnplaced(unplaced)
        : null;
    // Without a breakdown to hold them, what didn't fit is a short note.
    if (breakdown == null) {
      final l = _textsFor(ctx);
      for (final u in unplaced) {
        warnings
            .add('📅 ${l.doesNotFitToday}: ${u.name} (${_fmtReps(u.reps)})');
      }
    }

    return DayPlan(
      targetDate: date,
      activationLevel: level,
      blocks: blocks,
      contextSwitches: ScheduleAnalysis.countSwitches(blocks),
      aiReasoning: data['reasoning'] as String? ?? '',
      warnings: warnings,
      breakdown: breakdown,
    );
  }

  /// FIX (cycle #30): `b` used to be typed `Map<String, dynamic>`, which
  /// forced every call site to do `e.value as Map<String, dynamic>` in the
  /// argument expression -- outside this method's own try/catch below. A
  /// `blocks` entry that isn't a Map at all (a bare string, a number,
  /// `null` -- a plausible LLM slip) therefore threw a raw, uncaught
  /// `TypeError` straight out of `_parseResponse`, which then fell through
  /// `AiService.describeError`'s generic English fallback instead of the
  /// "no se pudo interpretar" message every other malformed-AI-response path
  /// already gets. `b` now takes `dynamic` and the Map cast happens inside
  /// the try block, the same shape `_parseMetric` above already used (whose
  /// own doc comment claimed parity with this method, which wasn't actually
  /// true until now).
  static DayBlock _parseBlock(
    dynamic b, {
    required int index,
    required String raw,
    Map<String, int> metricIds = const {},
  }) {
    try {
      final map = b as Map<String, dynamic>;
      final indicatorId = map['indicator_id']?.toString();
      return DayBlock(
        start: _parseTime(map['start'] as String),
        end: _parseTime(map['end'] as String),
        action: ActionType.fromString(map['action'] as String? ?? 'free'),
        description: map['description'] as String? ?? '',
        priority: (map['priority'] as num?)?.toInt() ?? 2,
        // The plan prompt asks for "kind"; "origin" is the older field.
        origin: map['kind'] as String? ?? map['origin'] as String? ?? 'ai',
        isFree: map['is_free'] as bool? ?? false,
        metricId: indicatorId == null ? null : metricIds[indicatorId],
        reps: (map['reps'] as num?)?.toDouble(),
      );
    } catch (e) {
      throw AiParseException('Block $index is malformed: $e', raw);
    }
  }

  /// Decodes the structured `{code, params}` warnings `AiContextBuilder`
  /// emits (see `PlanWarning.toJson()`) into human-readable strings.
  ///
  /// `ctx['warnings']` is a `List<Map<String, dynamic>>`, not a
  /// `List<String>` — a plain `List<String>.from(...)` cast on it throws a
  /// `TypeError` as soon as the list is non-empty (e.g. an annual event
  /// forces a higher activation level, or metrics exceed available time).
  static List<String> _decodeContextWarnings(List? raw, AppLocalizations l) {
    if (raw == null) return [];
    return raw.map((w) {
      final map = w as Map<String, dynamic>;
      final code = map['code'] as String? ?? '';
      final params =
          (map['params'] as Map?)?.cast<String, dynamic>() ?? const {};
      return _formatPlanWarning(code, params, l);
    }).toList();
  }

  /// The texts for the plan's language: the `language` the context carries
  /// (see `AiContextBuilder`), English when it has none.
  static AppLocalizations _textsFor(Map<String, dynamic> ctx) {
    final language = ctx['language'];
    final code = language is Map ? language['code'] : null;
    return l10nFor(code is String ? Locale(code) : null);
  }

  /// Translates an error caught around an `AiService` call into a clear
  /// message, in [l]'s language (the device's when omitted), safe to show
  /// directly in the UI.
  ///
  /// The exceptions below (see the top of this file) all have English
  /// `toString()`s (e.g. "No API key configured for anthropic. Go to
  /// Settings and add your key."), and `AiApiException`/`AiParseException`
  /// additionally embed a raw HTTP body / raw AI response that shouldn't be
  /// shown to the end user. Screens that catch these (currently
  /// `today_screen.dart` and `objective_form_screen.dart`) must call this
  /// instead of `e.toString()` so the rest of the (all-Spanish) UI doesn't
  /// leak English or raw response text into a `SnackBar`.
  static String describeError(Object error, [AppLocalizations? l]) {
    final texts = l ?? deviceL10n();
    if (error is MissingApiKeyException) {
      return texts.errorMissingApiKey(error.provider.name);
    }
    if (error is AiDisabledException) {
      return texts.errorAiOff;
    }
    if (error is DuaStellaAiException) {
      return error.error == DuaStellaAiError.signedOut
          ? texts.errorAiNeedsAccount
          : texts.errorAiNeedsPremium;
    }
    if (error is AiApiException) {
      // FIX (cycle #31): AnthropicProvider.complete/OpenAIProvider.complete
      // throw AiApiException with a synthetic statusCode of 0 for a
      // malformed-but-200-OK response shape (empty content/choices array, or
      // a block missing "text"/"message.content") -- see the "AI response
      // shape hardening (cycle #8)" tests in ai_service_test.dart. There's no
      // real HTTP status behind that 0, so the generic branch below used to
      // render it as "...(código 0). Inténtalo de nuevo en unos minutos.",
      // showing a status code that never came from any real response and
      // implying a transient server issue worth waiting out, when the actual
      // problem is that the AI's response didn't have the expected shape at
      // all. This must be classified distinctly, before the generic branch.
      if (error.statusCode == 0) {
        return texts.errorAiUnexpectedFormat;
      }
      return texts.errorAiService(error.statusCode);
    }
    if (error is AiParseException) {
      return texts.errorAiUnreadable;
    }
    if (error is TimeoutException) {
      return texts.errorAiTimeout;
    }
    if (error is SocketException || error is http.ClientException) {
      return texts.errorAiConnection;
    }
    debugPrint('AiService.describeError: unrecognized error: $error');
    return texts.errorUnexpected;
  }

  static String _formatPlanWarning(
      String code, Map<String, dynamic> params, AppLocalizations l) {
    switch (code) {
      case 'activation_raised_by_event':
        final level = params['level']?.toString() ?? '';
        return '⚠️ ${l.warnActivationRaised(localizedActivation(l, level))}';
      case 'metrics_exceed_available_time':
        final needed = params['recommended_minutes'] as num? ?? 0;
        final available = params['available_minutes'] as num? ?? 0;
        return '⚠️ ${l.warnMetricsExceedTime(needed, available, needed - available)}';
      default:
        return '⚠️ $code';
    }
  }

  static List<String> _validatePlan(
    List<DayBlock> blocks,
    Map<String, dynamic> ctx,
    UserConfig cfg,
  ) {
    // An indicator-driven plan is exactly as long as the reps need.
    final indicatorDriven = ctx['indicator_sessions'] is List;
    // Its "not enough time" forecast isn't shown: whether reps really
    // didn't fit is listed from the finished plan instead ("No caben hoy",
    // see _enforceIndicatorSessions and PlanBreakdown.unplaced).
    final contextWarnings = [
      for (final w in (ctx['warnings'] as List? ?? const []))
        if (!(indicatorDriven &&
            w is Map &&
            w['code'] == 'metrics_exceed_available_time'))
          w,
    ];
    final l = _textsFor(ctx);
    final warnings = _decodeContextWarnings(contextWarnings, l);
    final switches = ScheduleAnalysis.countSwitches(blocks);
    final activeMins = blocks
        .where((b) => !b.isFree)
        .fold<int>(0, (sum, b) => sum + b.durationMinutes);
    final minActive = ctx['target_active_min'] as int? ?? 0;
    final maxActive = ctx['target_active_max'] as int? ?? 1440;

    if (switches > cfg.maxContextSwitches) {
      warnings
          .add('⚠️ ${l.warnContextSwitches(switches, cfg.maxContextSwitches)}');
    }
    // Being under the activation level's minimum just means the user is on
    // pace, and over its maximum just means the reps due need it (they never
    // go outside the usable hours).
    if (!indicatorDriven && activeMins < minActive) {
      warnings.add('⚠️ ${l.warnActiveBelowMin(activeMins, minActive)}');
    }
    // Running over is expected when the context already warned about it.
    final overflowWarned = (ctx['warnings'] as List? ?? const [])
        .any((w) => w is Map && w['code'] == 'metrics_exceed_available_time');
    if (!indicatorDriven && activeMins > maxActive && !overflowWarned) {
      warnings.add('⚠️ ${l.warnActiveAboveMax(activeMins, maxActive)}');
    }

    return warnings;
  }

  /// Cross-checks every `ctx['template_blocks']` entry (the "Fixed
  /// recurring commitments. Never remove, shrink, or move them." note
  /// `AiContextBuilder` sends the AI — see
  /// `calendar_engine/ai_context_builder.dart`) against [blocks], since that
  /// note is only a prompt instruction with no guarantee the AI actually
  /// followed it.
  ///
  /// A fixed block is considered preserved only if some block has the exact
  /// same start, end, and action — i.e. it wasn't removed, shrunk, moved, or
  /// retyped. `description` is intentionally excluded from the match since
  /// the AI may legitimately rephrase it.
  ///
  /// Cycle #23: a warning alone doesn't satisfy "never remove, shrink, or
  /// move" — the plan itself still shipped the violation. Any commitment
  /// that isn't preserved is now repaired here: every block overlapping its
  /// original `[start, end)` range is discarded (a block that only touches
  /// the boundary, e.g. one ending exactly at the commitment's start, does
  /// not overlap and is left alone) and the exact commitment is re-inserted
  /// with `origin: 'fixed'`. A warning is still appended for each commitment
  /// that needed repairing, so the user knows the AI attempted a
  /// non-compliant edit even though the returned plan is now correct.
  ///
  /// Cycle #24: the cycle #23 fix had its own loophole -- once a commitment
  /// was found preserved, the loop moved on without checking whether some
  /// *other* block still overlapped that same range. A stray block
  /// double-booked on top of an otherwise-intact commitment still
  /// undermines it (the slot is no longer exclusively the user's), even
  /// though the commitment's own start/end/action were never touched. Any
  /// block overlapping a preserved commitment's range (other than the exact
  /// match itself) is now dropped too, with its own warning distinct from
  /// the "movido, acortado o eliminado" one above.
  static (List<DayBlock>, List<String>) _restoreFixedBlocks(
    List<DayBlock> blocks,
    Map<String, dynamic> ctx,
  ) {
    final templateBlocks = ctx['template_blocks'] as List?;
    if (templateBlocks == null || templateBlocks.isEmpty) {
      return (blocks, const []);
    }

    var result = List<DayBlock>.from(blocks);
    final warnings = <String>[];
    final l = _textsFor(ctx);

    for (final raw in templateBlocks) {
      final tb = raw as Map<String, dynamic>;
      final startStr = tb['start'] as String;
      final endStr = tb['end'] as String;
      final start = _parseTime(startStr);
      final end = _parseTime(endStr);
      final action = ActionType.fromString(tb['action'] as String? ?? 'free');
      final description = tb['description'] as String? ?? '';
      final priority = (tb['priority'] as num?)?.toInt() ?? 2;

      final startMin = _minutesOf(start);
      final endMin = _minutesOf(end);
      bool isExactMatch(DayBlock b) =>
          b.start == start && b.end == end && b.action == action;
      bool overlapsSlot(DayBlock b) =>
          _minutesOf(b.start) < endMin && _minutesOf(b.end) > startMin;

      final matchIndex = result.indexWhere(isExactMatch);
      if (matchIndex >= 0) {
        // The commitment itself survived intact -- but something else may
        // still be double-booked into its slot. A repeat of the commitment
        // itself is just dropped.
        final match = result[matchIndex];
        result = [
          for (final b in result)
            if (identical(b, match) || !isExactMatch(b)) b,
        ];
        final hasStrayOverlap =
            result.any((b) => !identical(b, match) && overlapsSlot(b));
        if (!hasStrayOverlap) continue;

        result = result
            .where((b) => identical(b, match) || !overlapsSlot(b))
            .toList();
        warnings.add(
            '⚠️ ${l.warnFixedOverlapRemoved(description, '$startStr–$endStr')}');
        continue;
      }

      result = result.where((b) => !overlapsSlot(b)).toList();
      result.add(DayBlock(
        start: start,
        end: end,
        action: action,
        description: description,
        priority: priority,
        origin: 'fixed',
        isFree: false,
      ));

      warnings
          .add('⚠️ ${l.warnFixedRestored(description, '$startStr–$endStr')}');
    }

    result.sort(_compareByStart);
    return (result, warnings);
  }

  static const _maxRestMinutes = 15;

  /// Longest an indicator block may be. Two blocks of the same indicator
  /// are kept at least [_minBreakMinutes] apart, so they can't add up to a
  /// longer one.
  static const _maxBlockMinutes = 300;
  static const _minBreakMinutes = 15;

  /// Makes the plan contain exactly `ctx['indicator_sessions']`' reps, since
  /// the prompt alone can't guarantee the AI got them right. No-op for a
  /// context without sessions.
  ///
  /// Blocks are accepted in the plan's step order, each only if it doesn't
  /// overlap (or sit within `transition_buffer` of) anything accepted before
  /// it and, for today, doesn't start before `current_time`:
  ///  1. fixed template blocks and `ctx['done_blocks']` as they are (a done
  ///     block the AI left out is put back, marked done);
  ///  2. one block per `today_events` entry with a `slot`, over exactly its
  ///     `slot_start`–`slot_end` whatever the AI did with it; then one block
  ///     per entry with a `duration_minutes`, of exactly that length -- any
  ///     other event block is dropped, and an event the AI left out (or
  ///     placed badly) goes in the first free gap;
  ///  3. indicator blocks, most urgent session first, shortened to the whole
  ///     reps they can hold and trimmed if the AI scheduled too many;
  ///  4. the reps still missing, in the free gaps of the usable window (from
  ///     now on, for today). What the window can't hold is left out, least
  ///     urgent first, with a warning;
  ///  5. rests (cut to [_maxRestMinutes]) wherever they still fit.
  /// Every other block is dropped. Nothing but fixed and done blocks is ever
  /// kept outside usable_start–usable_end, and every indicator block holds
  /// whole reps: only a session's very last piece may be a fraction, when
  /// the session itself ends in one (see ObjectivePacing.repsNeededToday).
  /// Then the time still free gets the sessions' extra reps
  /// ([_fillFreeTime]).
  static (List<DayBlock>, List<String>, List<UnplacedReps>)
      _enforceIndicatorSessions(
    List<DayBlock> blocks,
    Map<String, dynamic> ctx,
  ) =>
          _fillFreeTime(blocks, ctx, _placeWithPriority(blocks, ctx));

  /// [_placeSessions], with indicators limited to some hours placed first,
  /// since the others can go around them. Only when that leaves out reps due
  /// today of a priority indicator is it done again with priority indicators
  /// ahead of everything else in their goal, keeping whichever leaves out
  /// fewer of those. Repeating the last similar day (`same_day_blocks`) gives
  /// way too when keeping those times leaves out reps due today.
  static (List<DayBlock>, List<String>, List<UnplacedReps>) _placeWithPriority(
    List<DayBlock> blocks,
    Map<String, dynamic> ctx,
  ) {
    final priority = {
      for (final r
          in (ctx['indicator_sessions'] as List? ?? const []).cast<Map>())
        if (r['priority'] == true) r['metric_id'],
    };
    double missed(List<UnplacedReps> u) => u
        .where((r) => priority.contains(r.metricId))
        .fold(0.0, (sum, r) => sum + r.reps * r.minutesPerRep);
    double missedAny(List<UnplacedReps> u) =>
        u.fold(0.0, (sum, r) => sum + r.reps * r.minutesPerRep);
    var usual = _placeSessions(blocks, ctx);
    if (ctx['same_day_blocks'] != null && missedAny(usual.$3) > 1e-6) {
      final loose = _placeSessions(blocks, {...ctx}..remove('same_day_blocks'));
      if (missedAny(loose.$3) < missedAny(usual.$3) - 1e-6) usual = loose;
    }
    if (missed(usual.$3) < 1e-6) return usual;
    final first = _placeSessions(blocks, {...ctx, '_priority_first': true});
    return missed(first.$3) < missed(usual.$3) - 1e-6 ? first : usual;
  }

  /// Fills the time [placed] left free with the `extra_reps` of indicators
  /// without a daily limit (or below it): a goal of 200 lessons isn't one
  /// lesson a day when the day is free. Each such indicator gets an equal
  /// share of the free time, and the plan is placed again with those reps
  /// on top. Extra reps that don't fit are just left out (they're never
  /// "No caben hoy"), and when they'd crowd out reps due today the shares
  /// shrink, down to keeping [placed] as it was. An indicator limited to some
  /// hours can't use more than those, so what it can't use goes to the
  /// others. Inside a goal, its priority indicators use the shares of all
  /// its indicators first and the rest get what those can't use; each goal
  /// keeps the same time as without priorities.
  static (List<DayBlock>, List<String>, List<UnplacedReps>) _fillFreeTime(
    List<DayBlock> blocks,
    Map<String, dynamic> ctx,
    (List<DayBlock>, List<String>, List<UnplacedReps>) placed,
  ) {
    final raw = ctx['indicator_sessions'];
    if (raw is! List) return placed;
    final sessions = raw.cast<Map>();
    double extraOf(Map r) => (r['extra_reps'] as num?)?.toDouble() ?? 0;
    final fillable = [
      for (final r in sessions)
        if (r['metric_id'] is int &&
            extraOf(r) > 0 &&
            ((r['minutes_per_rep'] as num?) ?? 0) > 0)
          r,
    ];
    if (fillable.isEmpty) return placed;

    final (windowStart, windowEnd, buffer) = _windowOf(ctx);
    final meetings = [
      for (final (start, end) in _busyRanges(ctx))
        DayBlock(
          start: _fromMinutes(start),
          end: _fromMinutes(end),
          action: ActionType.personal,
          priority: 1,
        ),
    ];
    var free = 0;
    for (final (start, end)
        in _gaps([...placed.$1, ...meetings], windowStart, windowEnd, buffer)) {
      free += end - start;
    }

    double missedMinutes(List<UnplacedReps> u) =>
        u.fold(0.0, (sum, r) => sum + r.reps * r.minutesPerRep);
    final missedBefore = missedMinutes(placed.$3);

    // Shares [total] equally among [list], smallest limit first: what one
    // can't use goes to the ones after it. Returns what's left.
    final fullShare = <int, double>{};
    double shareOut(List<Map> list, double total, double Function(Map) limit) {
      final byLimit = [for (final r in list) (r, limit(r))]
        ..sort((a, b) => a.$2.compareTo(b.$2));
      var unshared = total;
      for (final (i, (r, max)) in byLimit.indexed) {
        final share = math.min(max, unshared / (byLimit.length - i));
        fullShare[r['metric_id'] as int] = share;
        unshared -= share;
      }
      return unshared;
    }

    double roomOf(Map r) =>
        _SessionSpec.fromJson(r).roomIn(windowStart, windowEnd).toDouble();
    shareOut(fillable, free.toDouble(), roomOf);

    // Inside each goal, its priority indicators use the goal's shares first.
    final byGoal = <Object, List<Map>>{};
    for (final r in fillable) {
      (byGoal[r['objective_id'] ?? 'metric ${r['metric_id']}'] ??= []).add(r);
    }
    for (final goal in byGoal.values) {
      final first = goal.where((r) => r['priority'] == true).toList();
      if (first.isEmpty) continue;
      final pool =
          goal.fold(0.0, (sum, r) => sum + fullShare[r['metric_id'] as int]!);
      final left = shareOut(
          first,
          pool,
          (r) => math.min(roomOf(r),
              extraOf(r) * (r['minutes_per_rep'] as num).toDouble()));
      shareOut(goal.where((r) => r['priority'] != true).toList(), left, roomOf);
    }

    // Fine steps: halving could give up half the day just because all of it
    // was slightly too much.
    for (var part = 1.0;
        free * part / fillable.length >= 1;
        part = part > 0.15 ? part - 0.1 : part / 2) {
      final filled = _placeWithPriority(blocks, {
        ...ctx,
        'indicator_sessions': [
          for (final r in sessions)
            if (!fullShare.containsKey(r['metric_id']))
              r
            else
              {
                ...r,
                'required_reps': r['reps_today'],
                'reps_today': (r['reps_today'] as num).toDouble() +
                    math.min(
                        extraOf(r),
                        (fullShare[r['metric_id']]! *
                                part /
                                (r['minutes_per_rep'] as num))
                            .ceilToDouble()),
              },
        ],
      });
      if (missedMinutes(filled.$3) <= missedBefore + 1e-6) return filled;
    }
    return placed;
  }

  /// The minutes `[start, end)` new blocks may use (for today, from the next
  /// 5-minute mark on) and the transition buffer around blocks.
  static (int, int, int) _windowOf(Map<String, dynamic> ctx) {
    final buffer = (ctx['transition_buffer'] as num?)?.toInt() ?? 0;
    var windowStart = _tryMinutes(ctx['usable_start']) ?? 0;
    final windowEnd = _tryMinutes(ctx['usable_end']) ?? 24 * 60;
    final now =
        ctx['is_today'] == true ? _tryMinutes(ctx['current_time']) : null;
    if (now != null && now > windowStart) {
      windowStart = ((now + 4) ~/ 5) * 5; // next 5-minute mark
    }
    return (windowStart, windowEnd, buffer);
  }

  /// [_enforceIndicatorSessions] for exactly `reps_today` of each session.
  static (List<DayBlock>, List<String>, List<UnplacedReps>) _placeSessions(
    List<DayBlock> blocks,
    Map<String, dynamic> ctx,
  ) {
    final busy = _busyRanges(ctx);
    final rawSessions = ctx['indicator_sessions'];
    if (rawSessions is! List) {
      return (_outsideBusy(blocks, busy), const [], const []);
    }

    final sessions = [
      for (final r in rawSessions.cast<Map>())
        if (r['metric_id'] is int) _SessionSpec.fromJson(r),
    ];
    final sessionById = {for (final s in sessions) s.metricId: s};
    final texts = _textsFor(ctx);

    List<Map> listOf(Object? l) => (l as List? ?? const []).cast<Map>();
    String keyOf(DayBlock b) =>
        '${_formatTime(b.start)}|${_formatTime(b.end)}|${b.action.name}';
    String keyOfMap(Map m) => '${m['start']}|${m['end']}|${m['action']}';
    final fixedKeys = {
      for (final m in listOf(ctx['template_blocks'])) keyOfMap(m),
    };

    // The time window and, for today, the moment before which nothing new
    // may start.
    final (windowStart, windowEnd, buffer) = _windowOf(ctx);
    final usableStart = _tryMinutes(ctx['usable_start']) ?? 0;
    final now =
        ctx['is_today'] == true ? _tryMinutes(ctx['current_time']) : null;

    final kept = <DayBlock>[];
    bool fits(DayBlock b) {
      final start = _minutesOf(b.start);
      final end = _minutesOf(b.end);
      if (now != null && start < now) return false; // already past
      if (end <= start) return false;
      if (start < usableStart || end > windowEnd) return false; // off hours
      // Same spacing as the gaps the app fills itself (see _gaps), and a
      // real break between two blocks of the same indicator.
      return !kept.any((k) {
        final gap = b.metricId != null && k.metricId == b.metricId
            ? math.max(buffer, _minBreakMinutes)
            : buffer;
        return _minutesOf(k.start) - gap < end &&
            _minutesOf(k.end) + gap > start;
      });
    }

    void keep(DayBlock b) => kept.add(b);

    // Meetings from the user's calendars, held as blocked time while the
    // plan is built (fits() and _gaps() keep everything off them), then
    // taken out again before returning.
    final meetings = [
      for (final (start, end) in busy)
        DayBlock(
          start: _fromMinutes(start),
          end: _fromMinutes(end),
          action: ActionType.personal,
          priority: 1,
          origin: 'external',
        ),
    ];
    kept.addAll(meetings);

    // The reps a block of [minutes] (at most [_maxBlockMinutes]) holds:
    // whole reps only, unless it holds everything that's [left] (the
    // session's last piece, which may be a fraction).
    double repsFor(double minutes, _SessionSpec s, double left) {
      final room = math.min(minutes, _maxBlockMinutes) / s.minutesPerRep;
      return left <= room + 1e-6 ? left : (room + 1e-6).floorToDouble();
    }

    // 1. Fixed blocks (each once, even if the AI repeated it) and done
    // blocks.
    final pending = <DayBlock>[];
    final fixedSeen = <String>{};
    for (final b in blocks) {
      if (fixedKeys.contains(keyOf(b))) {
        if (fixedSeen.add(keyOf(b))) kept.add(b);
      } else {
        pending.add(b);
      }
    }
    for (final d in listOf(ctx['done_blocks'])) {
      final start = _tryMinutes(d['start']);
      final end = _tryMinutes(d['end']);
      if (start == null || end == null) continue;
      final i = pending.indexWhere((b) => keyOf(b) == keyOfMap(d));
      final fromAi = i >= 0 ? pending.removeAt(i) : null;
      kept.add(DayBlock(
        start: _fromMinutes(start),
        end: _fromMinutes(end),
        action: ActionType.fromString(d['action']?.toString() ?? 'free'),
        description: d['description']?.toString() ?? fromAi?.description ?? '',
        priority: fromAi?.priority ?? 2,
        origin: d['origin']?.toString() ?? fromAi?.origin ?? 'ai',
        isDone: true,
        metricId: d['metric_id'] as int? ?? fromAi?.metricId,
        reps: (d['reps'] as num?)?.toDouble() ?? fromAi?.reps,
      ));
    }

    // 2. Today's events with a slot or a duration: exactly one block each.
    final doneEvents = [
      for (final d in listOf(ctx['done_blocks']))
        if (d['origin'] == 'event')
          d['description']?.toString().toLowerCase() ?? '',
    ];
    final aiEvents = pending.where((b) => b.origin == 'event').toList();
    pending.removeWhere((b) => b.origin == 'event');
    // Every event the AI knows by name, so a block written for one of them
    // is never taken for another just because it has the right length.
    final eventNames = [
      for (final key in ['today_events', 'prep_events', 'post_action_events'])
        for (final e in listOf(ctx[key]))
          if ((e['name']?.toString() ?? '').isNotEmpty)
            e['name'].toString().toLowerCase(),
    ];
    // Slot events take their whole part of the day: one block over exactly
    // slot_start–slot_end, wherever the AI put its own block (or if it left
    // it out). Placed before anything else is fitted, so nothing new goes
    // inside that time.
    for (final e in listOf(ctx['today_events'])) {
      if (e['slot'] == null) continue;
      final name = e['name']?.toString() ?? '';
      final lower = name.toLowerCase();
      final i = aiEvents.indexWhere((b) =>
          lower.isNotEmpty && b.description.toLowerCase().contains(lower));
      final fromAi = i >= 0 ? aiEvents.removeAt(i) : null;
      final start = _tryMinutes(e['slot_start']);
      final end = _tryMinutes(e['slot_end']);
      if (start == null || end == null || end <= start) continue;
      if (lower.isNotEmpty && doneEvents.any((t) => t.contains(lower))) {
        continue; // already done today
      }
      keep(DayBlock(
        start: _fromMinutes(start),
        end: _fromMinutes(end),
        action: fromAi?.action ?? ActionType.personal,
        description: fromAi == null || fromAi.description.isEmpty
            ? name
            : fromAi.description,
        priority: 1,
        origin: 'event',
      ));
    }

    final unplacedEvents = <(String, int)>[];
    for (final e in listOf(ctx['today_events'])) {
      final duration = (e['duration_minutes'] as num?)?.toInt();
      if (duration == null || duration <= 0) continue;
      final name = e['name']?.toString() ?? '';
      final lower = name.toLowerCase();
      if (lower.isNotEmpty && doneEvents.any((t) => t.contains(lower))) {
        continue; // already done today
      }
      // The AI's block for it: by name, else by length.
      var i = aiEvents.indexWhere((b) =>
          lower.isNotEmpty && b.description.toLowerCase().contains(lower));
      if (i < 0) {
        i = aiEvents.indexWhere((b) =>
            b.durationMinutes == duration &&
            !eventNames.any((n) => b.description.toLowerCase().contains(n)));
      }
      if (i >= 0) {
        final b = aiEvents.removeAt(i);
        if (_minutesOf(b.start) + duration <= windowEnd) {
          final exact = DayBlock(
            start: b.start,
            end: _addMinutes(b.start, duration),
            action: b.action,
            description: b.description.isEmpty ? name : b.description,
            priority: b.priority,
            origin: 'event',
          );
          if (fits(exact)) {
            keep(exact);
            continue;
          }
        }
      }
      unplacedEvents.add((name, duration));
    }
    // Blocks for events without a duration, or for prep/post-action events.
    var dropped = aiEvents.length;

    final warnings = <String>[];
    for (final (name, duration) in unplacedEvents) {
      int? slot;
      for (final (gapStart, gapEnd)
          in _gaps(kept, windowStart, windowEnd, buffer)) {
        if (gapEnd - gapStart >= duration) {
          slot = gapStart;
          break;
        }
      }
      if (slot == null) {
        warnings.add('📅 ${texts.warnScheduleFull(name, duration)}');
        continue;
      }
      keep(DayBlock(
        start: _fromMinutes(slot),
        end: _fromMinutes(slot + duration),
        action: ActionType.personal,
        description: name,
        priority: 1,
        origin: 'event',
      ));
    }

    // 3. The AI's indicator blocks.
    final perSession = <int, List<DayBlock>>{};
    final rests = <DayBlock>[];
    for (final b in pending) {
      if (b.metricId != null && sessionById.containsKey(b.metricId)) {
        (perSession[b.metricId!] ??= []).add(b);
      } else if (b.origin == 'rest' && !b.isFree) {
        rests.add(b);
      } else if (!b.isFree) {
        dropped++;
      }
    }

    DayBlock indicatorBlock(
            DayBlock b, _SessionSpec s, TimeOfDay start, double reps) =>
        DayBlock(
          start: start,
          end: _addMinutes(start, (reps * s.minutesPerRep - 1e-9).ceil()),
          action: b.action,
          description: _isWholeReps(reps)
              ? _repTitle(reps, s.label)
              : '${s.label} · ${_fmtReps(reps)} ${s.unit}',
          priority: b.priority,
          origin: 'indicator',
          metricId: s.metricId,
          reps: reps,
        );

    // Fit each AI block, earliest first, to the whole reps it can actually
    // hold (dropping any the AI scheduled beyond the session), and keep only
    // those that fit where they are.
    final missing = <int, double>{};
    final actionFor = <int, DayBlock>{};
    for (final s in sessions) {
      final own = (perSession[s.metricId] ?? const <DayBlock>[]).toList()
        ..sort(_compareByStart);
      if (own.isNotEmpty) actionFor[s.metricId] = own.first;
      var left = s.reps;
      for (final b in own) {
        if (left <= 1e-9) break;
        var reps = repsFor(b.durationMinutes.toDouble(), s, left);
        final stated = b.reps;
        if (stated != null && stated > 0 && stated + 1e-9 < reps) {
          reps = repsFor(stated * s.minutesPerRep, s, left);
        }
        if (reps <= 1e-9) continue;
        final block = indicatorBlock(b, s, b.start, reps);
        // In the past, off hours, outside the indicator's own hours or on
        // top of something else: re-placed in step 4.
        if (!fits(block) ||
            !s.allows(_minutesOf(block.start), _minutesOf(block.end))) {
          continue;
        }
        keep(block);
        left -= reps;
      }
      // Under a minute of work left is rounding, not a missing rep.
      if (left * s.minutesPerRep >= 1) missing[s.metricId] = left;
    }

    // 4. Place the missing reps in the free gaps.
    if (dropped > 0) {
      warnings.add('⚠️ ${texts.warnDroppedBlocks(dropped)}');
    }
    // Places [left] reps of [s] in the free gaps from minute [start] on,
    // earliest first, never outside its own hours. Returns the reps that didn't fit and where the last
    // placed block ends.
    (double, int) placeReps(
        _SessionSpec s, double left, DayBlock template, int start) {
      final brk = math.max(buffer, _minBreakMinutes);
      var lastEnd = start;
      for (final (gapStart, gapEnd) in _gaps(
          kept,
          math.max(math.max(windowStart, start), s.earliest ?? 0),
          math.min(windowEnd, s.latest ?? windowEnd),
          buffer)) {
        // Keep a break from this indicator's own blocks around the gap.
        var from = gapStart;
        var to = gapEnd;
        for (final k in kept.where((k) => k.metricId == s.metricId)) {
          final kStart = _minutesOf(k.start);
          final kEnd = _minutesOf(k.end);
          if (kEnd <= from && kEnd + brk > from) from = kEnd + brk;
          if (kStart >= to && kStart - brk < to) to = kStart - brk;
        }
        // A long gap holds several blocks of at most _maxBlockMinutes.
        while (left > 1e-9 && to > from) {
          final reps = repsFor((to - from).toDouble(), s, left);
          if (reps <= 1e-9 || (reps * s.minutesPerRep) < 1) break;
          final block = indicatorBlock(template, s, _fromMinutes(from), reps);
          keep(block);
          left -= reps;
          lastEnd = _minutesOf(block.end);
          from = lastEnd + brk;
        }
        if (left <= 1e-9) break;
      }
      return (left, lastEnd);
    }

    // Where each kind of work would rather start: mental work in the energy
    // peak, exercise in the energy valley (see UserConfig).
    int? startOf(Object? slot) =>
        slot is Map ? _tryMinutes(slot['start']) : null;
    final peakStart = startOf(ctx['energy_peak']);
    final valleyStart = startOf(ctx['energy_valley']);

    // The order sessions are placed in: those limited to some hours first
    // (tightest limit first), since anything else can go around them but they
    // have nowhere else to go. Inside a goal, its priority indicators then
    // take the places of its others, so other goals don't move: among those
    // limited and among those not, or with `_priority_first` (see
    // _placeWithPriority) across the whole goal.
    final priorityFirst = ctx['_priority_first'] == true;
    List<_SessionSpec> placingOrder(Iterable<_SessionSpec> list) {
      final all = list.toList();
      int room(_SessionSpec s) =>
          s.isLimited ? s.roomIn(windowStart, windowEnd) : 1 << 30;
      final sorted = all.toList()
        ..sort((a, b) {
          final byRoom = room(a).compareTo(room(b));
          return byRoom != 0
              ? byRoom
              : all.indexOf(a).compareTo(all.indexOf(b));
        });
      Object keyOf(_SessionSpec s) {
        final goal = s.objectiveId ?? -s.metricId;
        return priorityFirst ? goal : (goal, s.isLimited);
      }

      final inGoal = <Object, List<_SessionSpec>>{};
      for (final s in sorted) {
        (inGoal[keyOf(s)] ??= []).add(s);
      }
      final queues = {
        for (final e in inGoal.entries)
          e.key: [
            ...e.value.where((s) => s.isPriority),
            ...e.value.where((s) => !s.isPriority),
          ].iterator,
      };
      return [
        for (final s in sorted) (queues[keyOf(s)]!..moveNext()).current,
      ];
    }

    // "Same day every day": reps go at the times they had on the day being
    // repeated, before anything is placed by the usual rules, and stay there
    // (the regrouping below leaves them alone). A time that isn't possible
    // today (a meeting, the past, the indicator's own hours) just isn't used.
    // The time of an indicator with nothing left to do goes to one of the same
    // goal: the next step, or another that still has reps.
    final pinned = <int, double>{};
    final pinnedBlocks = <DayBlock>[];
    void pin(_SessionSpec s, Map slot, {required bool own}) {
      final id = s.metricId;
      final left = missing[id] ?? 0;
      final start = _tryMinutes(slot['start']);
      final end = _tryMinutes(slot['end']);
      if (left <= 1e-9 || start == null || end == null || end <= start) return;
      final template = actionFor[id] ??
          DayBlock(
              start: const TimeOfDay(hour: 0, minute: 0),
              end: const TimeOfDay(hour: 0, minute: 0),
              action: own
                  ? ActionType.fromString(slot['action']?.toString() ?? 'work')
                  : _guessAction(s),
              priority: 1);
      final stated = (slot['reps'] as num?)?.toDouble();
      for (final reps in [
        // The same reps, even if they take a little more or less time now;
        // else what fits in the time it had.
        if (own && stated != null && stated > 0)
          repsFor(math.min(stated, left) * s.minutesPerRep, s, left),
        repsFor((end - start).toDouble(), s, left),
      ]) {
        if (reps <= 1e-9 || reps * s.minutesPerRep < 1) continue;
        final block = indicatorBlock(template, s, _fromMinutes(start), reps);
        if (!fits(block) ||
            !s.allows(_minutesOf(block.start), _minutesOf(block.end))) {
          continue;
        }
        keep(block);
        pinnedBlocks.add(block);
        pinned[id] = (pinned[id] ?? 0) + reps;
        actionFor[id] ??= template;
        final rest = left - reps;
        if (rest * s.minutesPerRep >= 1) {
          missing[id] = rest;
        } else {
          missing.remove(id);
        }
        return;
      }
    }

    final sameDay = priorityFirst
        ? const <Map>[]
        : (listOf(ctx['same_day_blocks']).toList()
          ..sort((a, b) => (_tryMinutes(a['start']) ?? 0)
              .compareTo(_tryMinutes(b['start']) ?? 0)));
    for (final s in placingOrder(sessions)) {
      for (final slot in sameDay.where((x) => x['metric_id'] == s.metricId)) {
        pin(s, slot, own: true);
      }
    }
    for (final slot
        in sameDay.where((x) => !sessionById.containsKey(x['metric_id']))) {
      final goal = slot['objective_id'];
      if (goal == null) continue;
      for (final s in placingOrder(sessions)) {
        if (s.objectiveId == goal && (missing[s.metricId] ?? 0) > 1e-9) {
          pin(s, slot, own: false);
          break;
        }
      }
    }

    // Inside each group in urgency order (most behind first), so the most
    // urgent ones get their preferred hours.
    for (final s in placingOrder(sessions)) {
      var left = missing[s.metricId] ?? 0;
      if (left <= 1e-9) continue;
      final template = actionFor[s.metricId] ??
          DayBlock(
              start: const TimeOfDay(hour: 0, minute: 0),
              end: const TimeOfDay(hour: 0, minute: 0),
              action: _guessAction(s),
              priority: 1);
      final preferred = switch (_kindOf(template.action)) {
        1 => peakStart,
        0 => valleyStart,
        _ => null,
      };
      if (preferred != null && preferred > windowStart) {
        (left, _) = placeReps(s, left, template, preferred);
      }
      // Whatever didn't fit there, from the start of the day.
      if (left > 1e-9) (left, _) = placeReps(s, left, template, windowStart);
    }

    // Thematic hours: one objective after another (all of chess, then all of
    // German, then ...), never chess → German → chess -- also when chess has
    // several indicators, and also when the day is full. Inside an objective
    // its indicators go one after the other. Objectives keep the order they
    // first appear in (today's done blocks count, so a half-done subject
    // continues first), physical ones grouped together and mental ones
    // together. The work is rebuilt from the first indicator block on;
    // fixed, done and event blocks stay where they are.
    final movable = kept
        .where((b) =>
            b.origin == 'indicator' &&
            !b.isDone &&
            !pinnedBlocks.any((p) => identical(p, b)))
        .toList()
      ..sort(_compareByStart);
    final doneToday = kept
        .where((b) => b.origin == 'indicator' && b.isDone)
        .toList()
      ..sort(_compareByStart);
    if (movable.length > 1) {
      int groupOf(int metricId) =>
          sessionById[metricId]?.objectiveId ?? -metricId;
      final kindRank = <int, int>{};
      final groupSeen = <int, int>{};
      final firstSeen = <int, int>{};
      final templateOf = <int, DayBlock>{};
      for (final (i, b) in [...doneToday, ...movable].indexed) {
        final id = b.metricId;
        if (id == null || !sessionById.containsKey(id)) continue;
        kindRank.putIfAbsent(_kindOf(b.action), () => kindRank.length);
        groupSeen.putIfAbsent(groupOf(id), () => i);
        firstSeen.putIfAbsent(id, () => i);
        templateOf.putIfAbsent(id, () => b);
      }
      // A group's kind is the kind of its first block.
      final groupKind = <int, int>{};
      for (final id in firstSeen.keys) {
        groupKind.putIfAbsent(
            groupOf(id), () => _kindOf(templateOf[id]!.action));
      }
      final order = [
        for (final s in sessions)
          if (firstSeen.containsKey(s.metricId)) s.metricId,
      ]..sort((a, b) {
          final ga = groupOf(a), gb = groupOf(b);
          final byKind =
              kindRank[groupKind[ga]]!.compareTo(kindRank[groupKind[gb]]!);
          if (byKind != 0) return byKind;
          final byGroup = groupSeen[ga]!.compareTo(groupSeen[gb]!);
          return byGroup != 0
              ? byGroup
              : firstSeen[a]!.compareTo(firstSeen[b]!);
        });

      kept.removeWhere(movable.contains);
      final firstStart = _minutesOf(movable.first.start);
      var cursor = firstStart;
      // Sessions limited to some hours go in those hours: that matters more
      // than staying next to their subject. Inside a goal, priority ones go
      // ahead of the others.
      for (final s
          in placingOrder([for (final id in order) sessionById[id]!])) {
        final id = s.metricId;
        // Reps staying at the day's repeated times aren't placed again.
        final toPlace = s.reps - (pinned[id] ?? 0);
        if (s.isLimited) {
          final template = templateOf[id]!;
          final (left, _) = placeReps(s, toPlace, template, firstStart);
          if (left > 1e-9) placeReps(s, left, template, windowStart);
          continue;
        }
        // Everything due today, including reps the first pass couldn't fit.
        // Right after the previous subject, never waiting for its preferred
        // hour: the energy peak/valley only decided the order and where the
        // day's work starts, not idle gaps between subjects.
        final (_, lastEnd) = placeReps(s, toPlace, templateOf[id]!, cursor);
        cursor = math.max(cursor, lastEnd);
      }
    }

    // What really didn't fit (never wedged between other subjects): listed
    // under "No caben hoy" for the user to add at the end of the day if
    // they want; otherwise the pacing spreads it over the next days.
    final unplaced = <UnplacedReps>[];
    for (final s in sessions) {
      final placed = kept
          .where((b) => b.metricId == s.metricId && !b.isDone)
          .fold(0.0, (sum, b) => sum + (b.reps ?? 0));
      // Extra reps that didn't fit are no loss (see _fillFreeTime).
      final left = s.requiredReps - placed;
      if (left * s.minutesPerRep >= 1) {
        unplaced.add(UnplacedReps(
          metricId: s.metricId,
          name: s.name,
          label: s.label,
          reps: left,
          minutesPerRep: s.minutesPerRep,
          action: actionFor[s.metricId]?.action ?? _guessAction(s),
        ));
      }
    }

    // 5. Rests, wherever they still fit.
    for (final b in rests..sort(_compareByStart)) {
      final rest = b.durationMinutes <= _maxRestMinutes
          ? b
          : _withTimes(b, b.start, _addMinutes(b.start, _maxRestMinutes));
      if (fits(rest)) kept.add(rest);
    }

    kept.removeWhere((b) => meetings.any((m) => identical(m, b)));
    // Fixed blocks and slot events were placed without fits(): cut them
    // around the meetings too.
    final result = _outsideBusy(kept, busy)..sort(_compareByStart);
    return (result, warnings, unplaced);
  }

  /// The `ctx['external_busy']` meetings as `[start, end)` minute ranges
  /// (0..1440), sorted by start.
  static List<(int, int)> _busyRanges(Map<String, dynamic> ctx) {
    final out = <(int, int)>[];
    for (final m in (ctx['external_busy'] as List? ?? const []).cast<Map>()) {
      final start = (m['start_minute'] as num?)?.toInt();
      final end = (m['end_minute'] as num?)?.toInt();
      if (start == null || end == null) continue;
      final s = start.clamp(0, 24 * 60);
      final e = end.clamp(0, 24 * 60);
      // Before the day's end after midnight: the night before, which isn't
      // this plan's (its clock times would read as the end of the day).
      if (s <= TimeUtils.nextDayUntil) continue;
      if (e > s) out.add((s, e));
    }
    return out..sort((a, b) => a.$1.compareTo(b.$1));
  }

  /// [blocks] with no plan block on top of a [busy] meeting. Free and done
  /// blocks stay as they are. An indicator block that overlaps one is
  /// dropped (it holds whole reps, so it can't just be cut); any other block
  /// keeps only its parts outside the meetings.
  static List<DayBlock> _outsideBusy(
      List<DayBlock> blocks, List<(int, int)> busy) {
    if (busy.isEmpty) return blocks;
    final out = <DayBlock>[];
    for (final b in blocks) {
      final start = _minutesOf(b.start);
      final end = _minutesOf(b.end);
      final hit = busy.where((r) => r.$1 < end && r.$2 > start).toList();
      if (b.isFree || b.isDone || hit.isEmpty) {
        out.add(b);
        continue;
      }
      if (b.metricId != null || b.reps != null) continue;
      var cursor = start;
      for (final (s, e) in hit) {
        if (s > cursor) {
          out.add(_withTimes(b, _fromMinutes(cursor), _fromMinutes(s)));
        }
        if (e > cursor) cursor = e;
      }
      if (end > cursor) {
        out.add(_withTimes(b, _fromMinutes(cursor), _fromMinutes(end)));
      }
    }
    return out;
  }

  // Word starts (see _guessFrom); entries with a space or "-" match as
  // they are.
  static const _exerciseWords = [
    'correr',
    'gimnasio',
    'gym',
    'pesas',
    'deporte',
    'nadar',
    'nataci',
    'bici',
    'ciclismo',
    'yoga',
    'fútbol',
    'futbol',
    'baloncesto',
    'tenis',
    'pádel',
    'padel',
    'caminar',
    'andar',
    'flexiones',
    'sentadilla',
    'abdominal',
    'cardio',
    'estirami',
    'run',
    'jog',
    'swim',
    'workout',
    'walk',
    'push-up',
    'squat',
  ];

  // Exercise, unless something in the text says study: "ejercicios" and
  // "exercises" of a subject, "carrera" (a degree), "train" a model.
  static const _maybeExerciseWords = [
    'ejercicio',
    'exercise',
    'entren',
    'train',
    'carrera',
  ];

  static const _learningWords = [
    'leer',
    'lectura',
    'libro',
    'página',
    'pagina',
    'capítulo',
    'capitulo',
    'tema',
    'asignatura',
    'examen',
    'exámenes',
    'apuntes',
    'lecci',
    'teor',
    'resolver',
    'estudi',
    'aprend',
    'aprobar',
    'idioma',
    'alemán',
    'aleman',
    'inglés',
    'ingles',
    'francés',
    'frances',
    'italiano',
    'chino',
    'japonés',
    'japones',
    'vocabulario',
    'gramática',
    'gramatica',
    'curso',
    'clase',
    'grado',
    'universi',
    'uned',
    'ajedrez',
    'problem',
    'repas',
    'practicar',
    'lógica',
    'logica',
    'matemát',
    'matemat',
    'estadíst',
    'estadist',
    'read',
    'chapter',
    'topic',
    'subject',
    'exam',
    'notes',
    'lesson',
    'theory',
    'solve',
    'study',
    'studi',
    'learn',
    'review',
    'revise',
    'degree',
    'vocabulary',
    'grammar',
    'chess',
    'course',
    'class',
    'logic',
    'math',
    'statistic',
    'quiz',
  ];
  static const _creativeWords = [
    'escribir',
    'escritura',
    'dibuj',
    'pintar',
    'música',
    'musica',
    'guitarra',
    'piano',
    'compon',
    'diseñ',
    'disen',
    'video',
    'vídeo',
    'foto',
    'write',
    'draw',
    'paint',
    'music',
  ];

  /// The block action for an indicator when no AI chose one, guessed from
  /// its name, unit and tree part, or else its goal's name: exercise,
  /// creative, learning, or work by default. Words match only at the start
  /// of a word ("corregir" is not "corre", "estándar" is not "andar"), and
  /// words that are also study ("ejercicios" of a subject, "train" a
  /// model) count as exercise only when nothing says study.
  static ActionType _guessAction(_SessionSpec s) =>
      _guessFrom('${s.name} ${s.label} ${s.unit} ${s.task}') ??
      _guessFrom(s.goal) ??
      ActionType.work;

  static final _wordSplit = RegExp(r'[^\p{L}\p{N}]+', unicode: true);

  static ActionType? _guessFrom(String raw) {
    final text = raw.toLowerCase();
    final words = text.split(_wordSplit).where((w) => w.isNotEmpty).toList();
    bool any(List<String> list) =>
        list.any((k) => k.contains(' ') || k.contains('-')
            ? text.contains(k)
            : words.any((w) => w.startsWith(k)));
    if (any(_exerciseWords)) return ActionType.exercise;
    if (any(_creativeWords)) return ActionType.creative;
    if (any(_learningWords)) return ActionType.learning;
    if (any(_maybeExerciseWords)) return ActionType.exercise;
    return null;
  }

  /// Kind of work a block is, for the thematic regrouping at the end of
  /// [_enforceIndicatorSessions]: physical, mental, or anything else.
  static int _kindOf(ActionType a) => switch (a) {
        ActionType.exercise => 0,
        ActionType.learning ||
        ActionType.work ||
        ActionType.creative ||
        ActionType.admin =>
          1,
        _ => 2,
      };

  /// Free `[start, end)` minute ranges inside the window, keeping [buffer]
  /// minutes away from every existing block -- including one that ends
  /// right at (or just before) [windowStart].
  static List<(int, int)> _gaps(
      List<DayBlock> blocks, int windowStart, int windowEnd, int buffer) {
    // Each block, padded by the buffer on both sides.
    final busy = [
      for (final b in blocks)
        (_minutesOf(b.start) - buffer, _minutesOf(b.end) + buffer)
    ]..sort((a, b) => a.$1.compareTo(b.$1));
    final gaps = <(int, int)>[];
    var cursor = windowStart;
    for (final (start, end) in busy) {
      if (start > cursor) {
        gaps.add((cursor, start < windowEnd ? start : windowEnd));
      }
      if (end > cursor) cursor = end;
    }
    if (windowEnd > cursor) gaps.add((cursor, windowEnd));
    return gaps.where((g) => g.$2 > g.$1).toList();
  }

  static bool _isWholeReps(double v) => (v - v.roundToDouble()).abs() < 1e-9;

  static String _fmtReps(double v) => (v - v.roundToDouble()).abs() < 1e-9
      ? v.round().toString()
      : v.toStringAsFixed(v < 1 ? 2 : 1);

  static int? _tryMinutes(Object? hhmm) {
    if (hhmm is! String) return null;
    try {
      return _minutesOf(_parseTime(hhmm));
    } on FormatException {
      return null;
    }
  }

  /// Back to a clock time. Up to the end of a day that runs past midnight
  /// (`TimeUtils.nextDayUntil`), minutes 1440 and up are the next day's
  /// clock (1470 → 00:30); otherwise the day ends at 23:59.
  static TimeOfDay _fromMinutes(int m) {
    final last = TimeUtils.nextDayUntil < 0
        ? 24 * 60 - 1
        : 24 * 60 + TimeUtils.nextDayUntil;
    final clamped = m.clamp(0, last) % (24 * 60);
    return TimeOfDay(hour: clamped ~/ 60, minute: clamped % 60);
  }

  static TimeOfDay _addMinutes(TimeOfDay t, int minutes) =>
      _fromMinutes(_minutesOf(t) + minutes);

  static DayBlock _withTimes(DayBlock b, TimeOfDay start, TimeOfDay end) =>
      DayBlock(
        start: start,
        end: end,
        action: b.action,
        description: b.description,
        priority: b.priority,
        origin: b.origin,
        isFree: b.isFree,
        metricId: b.metricId,
        reps: b.reps,
      );

  // ── Helpers ────────────────────────────────────────────────────────────────

  static TimeOfDay _parseTime(String hhmm) {
    final parts = hhmm.split(':');
    if (parts.length != 2) throw FormatException('Invalid time: $hhmm');
    return TimeOfDay(hour: int.parse(parts[0]), minute: int.parse(parts[1]));
  }

  /// Minutes of the plan's day: past 1440 after midnight when the usable
  /// hours run past it (see `TimeUtils.planMinute`), so 00:30 comes after
  /// 23:00 in every comparison below.
  static int _minutesOf(TimeOfDay t) => TimeUtils.planMinute(t);

  static String _formatTime(TimeOfDay t) =>
      '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

  /// FIX (cycle #20): this used to run three `multiLine: true` `replaceAll`s
  /// with `^`/`$` anchors, which strip *any* line in the whole response that
  /// happens to start/end with a fence marker -- not just the outermost
  /// wrapping fence. A multi-line JSON body whose `reasoning`/`description`
  /// field mentions a code fence, or that the AI otherwise formats across
  /// several physical lines, could have an unrelated line mangled before
  /// `jsonDecode` ever runs. This strips only a single leading fence marker
  /// from the true start of the trimmed response, and a single trailing
  /// fence marker from the true end -- exactly "the whole response is
  /// wrapped in one code fence," nothing more.
  static String _stripMarkdownFences(String raw) {
    var s = raw.trim();
    if (s.startsWith('```json')) {
      s = s.substring('```json'.length);
    } else if (s.startsWith('```')) {
      s = s.substring('```'.length);
    }
    s = s.trimLeft();
    if (s.endsWith('```')) {
      s = s.substring(0, s.length - '```'.length);
    }
    s = s.trim();
    if (s.startsWith('{') || s.startsWith('[')) return s;
    // A sentence before (or after) the JSON, fenced or not: keep the part
    // from the first `{`/`[` to the last matching `}`/`]`.
    final obj = s.indexOf('{');
    final arr = s.indexOf('[');
    final useArr = arr != -1 && (obj == -1 || arr < obj);
    final start = useArr ? arr : obj;
    final end = s.lastIndexOf(useArr ? ']' : '}');
    if (start == -1 || end <= start) return s;
    return s.substring(start, end + 1);
  }

  static int _compareByStart(DayBlock a, DayBlock b) {
    return _minutesOf(a.start).compareTo(_minutesOf(b.start));
  }
}

/// One `ctx['indicator_sessions']` entry, as AiService reads it back.
class _SessionSpec {
  final int metricId;

  /// The objective it belongs to, when the context says (its indicators
  /// are scheduled together).
  final int? objectiveId;
  final String name;

  /// Block title: the indicator's action description, or its name.
  final String label;
  final String unit;

  /// Its tree part and the part above it ("Solve past exam exercises
  /// Logic"), and its goal's name: what [AiService._guessAction] reads.
  final String task;
  final String goal;
  final double reps;

  /// The part of [reps] due today; the rest are extra reps filling free
  /// time (see AiService._fillFreeTime).
  final double requiredReps;
  final double minutesPerRep;

  /// The only minutes it may be placed in, as plan minutes; null = no limit
  /// on that side (see Metric.timeFrom).
  final int? earliest;
  final int? latest;

  /// See Metric.isPriority.
  final bool isPriority;

  _SessionSpec.fromJson(Map r)
      : metricId = r['metric_id'] as int,
        objectiveId = r['objective_id'] as int?,
        name = r['name']?.toString() ?? '',
        label = r['name']?.toString() ?? '',
        unit = r['unit']?.toString() ?? '',
        task = [r['task'], r['indicator']]
            .whereType<Object>()
            .map((e) => e.toString())
            .join(' '),
        goal = r['goal']?.toString() ?? '',
        reps = (r['reps_today'] as num).toDouble(),
        requiredReps =
            ((r['required_reps'] ?? r['reps_today']) as num).toDouble(),
        minutesPerRep = (r['minutes_per_rep'] as num).toDouble(),
        earliest = AiService._tryMinutes(r['time_from']),
        latest = _latestOf(r),
        isPriority = r['priority'] == true;

  /// `time_to` in plan minutes: on the next day when it's before `time_from`.
  static int? _latestOf(Map r) {
    final from = AiService._tryMinutes(r['time_from']);
    final to = AiService._tryMinutes(r['time_to']);
    return from != null && to != null && to <= from ? to + 24 * 60 : to;
  }

  bool get isLimited => earliest != null || latest != null;

  /// Whether a block over `[start, end)` is inside its hours.
  bool allows(int start, int end) =>
      (earliest == null || start >= earliest!) &&
      (latest == null || end <= latest!);

  /// Minutes of `[windowStart, windowEnd)` it may be placed in.
  int roomIn(int windowStart, int windowEnd) {
    final room = math.min<int>(windowEnd, latest ?? windowEnd) -
        math.max<int>(windowStart, earliest ?? windowStart);
    return math.max<int>(0, room);
  }
}

/// A bottom part of a goal's breakdown: what to do, whether it is done
/// once, and the parts above it from the goal down (the goal left out).
/// [minutes] is the AI's guess of the whole part's time, when it gave one.
typedef BreakdownLeaf = ({
  String title,
  bool once,
  num? minutes,
  List<String> above,
  // The part's own date (YYYY-MM-DD), earlier than the goal's deadline
  // (a first-semester subject); null for the goal's.
  String? by,
  // The goal's branches (parts right under it) that must be done before
  // this part's branch can start; see Metric.needs.
  List<String> needs
});

/// One split answer: whether a part that can be started is done once, and
/// the smaller parts it splits into (empty when it can be started).
typedef _Split = ({
  bool once,
  num? minutes,
  List<String> parts,
  // Dates the answer gave some of [parts] (part → YYYY-MM-DD).
  Map<String, String> by,
  // The parts are the user's own list (their subjects, their jobs).
  bool fromUser,
  // Which of [parts] wait for which others (part → parts first); only
  // names among [parts], never itself, and never in a circle.
  Map<String, List<String>> needs
});
