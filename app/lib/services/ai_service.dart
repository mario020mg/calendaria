import 'dart:async';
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
        'max_tokens': maxTokens,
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

    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    final content = decoded['content'];
    if (content is! List || content.isEmpty) {
      throw const AiApiException(AIProvider.anthropic, 0,
          'Malformed response: empty or missing "content" array');
    }
    final first = content.first;
    final text = first is Map ? first['text'] : null;
    if (text is! String) {
      throw const AiApiException(AIProvider.anthropic, 0,
          'Malformed response: content block missing a "text" field');
    }
    return text;
  }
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

    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    final choices = decoded['choices'];
    if (choices is! List || choices.isEmpty) {
      throw const AiApiException(AIProvider.openai, 0,
          'Malformed response: empty or missing "choices" array');
    }
    final first = choices.first;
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
    final decoded = jsonDecode(response.body);
    final text = decoded is Map ? decoded['text'] : null;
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
          description: fitReps == reps
              ? null
              : _repTitle(fitReps!, _repLabel(b)),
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

  /// How metrics are made, shared by [_metricSystemPrompt] and
  /// [_objectivesSystemPrompt] (the free demo's prompt in `server/src/ai.js`
  /// keeps a shorter version, without start, dose or checkpoint): where the
  /// user starts, who has already reached the goal, how much practice that
  /// takes, then the repeatable actions that deliver it. Metrics decide
  /// whether the user reaches the goal or loses their time.
  static const _metricMethod = '''
The metrics are the whole plan: if the user does every repetition, they must
reach the goal. Do everything in your hand to make that true; never settle
for a token effort. Build them in four steps:
1. Starting point: where the user is today, from what they said (a current
   value, their level, their experience). If they didn't say, assume a
   beginner. Write it in "start".
2. Profile: picture someone who has ALREADY reached this goal. List their
   attributes: the skills, habits, capacity and results that make them
   different from the user today. Write them in "profile".
3. Dose: how much deliberate practice closing that gap typically takes,
   from well-known benchmarks (e.g. hours of study per language level,
   weekly mileage of a race training plan, study hours per exam). Say it in
   one sentence with its numbers in "dose", and the total hours in
   "dose_hours". The metrics' targets × minutes must add up to that dose.
   If it doesn't fit in the time the user has before the deadline, keep the
   dose anyway and say so in "warning" (e.g. which deadline would work);
   never shrink the work to make it look easy. Otherwise "warning" is "".
4. Metrics: every profile attribute is built by at least one metric, and
   each metric must be:
   - one concrete action that the user can start without thinking ("Easy 5
     km run", not "Improve endurance"; "20 flashcards", not "Study
     vocabulary"), using the methods that work best for this kind of goal
     (spaced repetition, past exam papers, deliberate practice on weak
     points, real use of the skill...);
   - simple to follow through: one repetition is the same small action
     every time, done in one sitting, with nothing to plan or decide on the
     day. When the work must get harder, make the harder stage its own
     metric ("Easy 5 km run", then "Easy 10 km run");
   - countable: one repetition is one unit, and the target says how many
     until the deadline;
   - directly causal: doing every repetition makes the goal very likely. No
     vague, decorative, "track your progress", "think about" or "review
     your goals" metrics; the checkpoint below is the only test allowed.
   Include exactly one checkpoint metric ("checkpoint": true) that tests
   the goal itself at regular intervals (a mock exam, a timed run, a real
   conversation, a weigh-in), so a plan that isn't working shows up early.
   Each metric's "name" is that action, the only text the user sees, read at
   a glance like a to-do: 2 to 4 words, at most 30 characters ("Easy 5 km
   run", "20 flashcards", "Install one window").
learning_rate: how much quicker a repetition gets with practice, as the
exponent b of the power law of practice (repetition n takes
minutes_per_unit × n^-b; minutes_per_unit is the FIRST repetition's time).
0 when the time is fixed by nature (timed sessions such as "run 30 min",
habits, sleep) or the action gets harder on purpose as it progresses; 0.1–0.2
for varied tasks of one kind (new lessons, new texts); 0.2–0.4 for the same
task repeated (the same kind of problem, drill or form). Count the faster
repetitions when you size the targets for the dose.
''';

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

  /// Holds the AI to its own dose (see [_metricMethod]): a daily habit's
  /// target becomes the days until the deadline, and when the other
  /// metrics add up to less than 80% of `dose_hours`, their targets
  /// (not the checkpoint's) grow until they reach it. Work is counted on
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
    for (final m in metrics) {
      if (m['once_per_day'] == true && daysLeft > 0) m['target'] = daysLeft;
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
    if (scalable.isEmpty || need <= 0 || have() >= 0.8 * need) return;
    // Faster reps make the work grow slower than the targets: a few rounds.
    for (var round = 0; round < 8 && have() < need - 1; round++) {
      final factor = need / have();
      for (final m in scalable) {
        m['target'] = (targetOf(m) * factor).ceil();
      }
    }
  }

  static const _metricSystemPrompt = '''
You are a life-coach assistant. Given a life goal, suggest 2–5 metrics that
make achieving that goal inevitable if completed.

$_metricMethod
If the metrics can only be done in order (each one needs the previous one
finished first, e.g. learn to float → kick → swim laps), set "sequential" to
true and list them in that order. Otherwise set it to false.

Return ONLY valid JSON, no markdown:
{
  "start": "Where the user starts",
  "profile": ["Attribute of someone who already reached it", "..."],
  "dose": "Going from A to B usually takes about N hours of ...",
  "dose_hours": 120,
  "warning": "",
  "sequential": false,
  "metrics": [
    {
      "builds": "Which profile attribute it builds",
      "name": "Short name for the metric",
      "unit": "problems|books|sessions|hours|km…",
      "target": 10000,
      "minutes_per_unit": 3,
      "once_per_day": false,
      "checkpoint": false,
      "learning_rate": 0.3
    }
  ]
}

minutes_per_unit is how many minutes of focused work yield one unit of progress.
once_per_day: true when doing it more than once on the same day makes no
sense (a daily habit such as "drink 2 l of water", "take the vitamins",
"sleep 8 hours"); its target is then the number of days.
Write start, profile, dose, warning, name and unit in
the language the user prompt's LANGUAGE line names; keep JSON keys in
English.
''';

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
          if (a is Map && (a['description']?.toString().trim() ?? '').isNotEmpty)
            PostEventAction(
              eventId: 0,
              description: a['description'].toString().trim(),
              deadlineHours: switch (a['deadline_hours']) {
                final num h when h > 0 && h <= _maxDeadlineHours => h.toDouble(),
                _ => 24,
              },
              actionType:
                  ActionType.fromString(a['action_type']?.toString() ?? 'admin'),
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
    final prompt = '''
Goal: $objectiveName
Description: ${objectiveDescription.isEmpty ? 'None provided' : objectiveDescription}
Target: $objectiveGoal $objectiveUnit
Deadline: ${objectiveDeadline.toIso8601String().substring(0, 10)} ($daysUntil days from now)
${_metricContext(startingPoint: startingPoint, spareMinutesPerDay: spareMinutesPerDay, otherGoals: otherGoals)}

Suggest metrics that make this goal inevitable.

${aiLanguageInstruction(aiLanguage(locale))}
''';

    // Room for the start, profile and dose written before the metrics.
    final raw = await _callWithRetry(cfg, prompt,
        systemPrompt: _metricSystemPrompt, maxTokens: 4096);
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
    final sequential = data['sequential'] == true;
    final metrics = [
      for (final (i, m) in (data['metrics'] as List).indexed)
        _parseMetric(m, index: i, raw: raw),
    ];
    applyDose(metrics, data['dose_hours'], daysUntil);
    return [
      for (final m in metrics)
        _splitLongRepMap(m
          ..['sequential'] = sequential
          ..['max_reps_per_day'] = m['once_per_day'] == true ? 1.0 : null
          // Why these metrics are enough, shown with them.
          ..['dose'] = data['dose']?.toString().trim() ?? ''
          ..['warning'] = data['warning']?.toString().trim() ?? ''),
    ];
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
      ..['unit'] = '1/$parts ${m['unit'] ?? ''}'.trim();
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
      return map;
    } catch (e) {
      throw AiParseException('Metric $index is malformed: $e', raw);
    }
  }

  // ── Objective builder ──────────────────────────────────────────────────────

  static const _objectivesSystemPrompt = '''
You are a life-coach assistant. The user writes, in their own words, one or
more goals they want to reach. Turn EACH goal they wrote into a measurable
objective. Never invent goals they didn't write, and never merge two
different goals into one.

For each objective:
- name: short.
- unit and goal: what is measured and the number to reach (e.g. "kg", 10).
- deadline: "YYYY-MM-DD". Use the user's date if they gave one; otherwise
  pick a realistic one after today.
- 2–5 metrics that make the goal inevitable, made with the method below.
  When there are several goals, the time the user has is shared by all of
  them.
- sequential: true only if the metrics can only be done in order (each needs
  the previous one finished first); then list them in that order.

$_metricMethod
Return ONLY valid JSON, no markdown:
{
  "objectives": [
    {
      "start": "Where the user starts",
      "profile": ["Attribute of someone who already reached it", "..."],
      "name": "...",
      "description": "Why it matters, one sentence",
      "unit": "kg",
      "goal": 10,
      "deadline": "YYYY-MM-DD",
      "dose": "Going from A to B usually takes about N hours of ...",
      "dose_hours": 120,
      "warning": "",
      "sequential": false,
      "metrics": [
        {
          "builds": "Which profile attribute it builds",
          "name": "Short name for the metric",
          "unit": "sessions|pages|km…",
          "target": 60,
          "minutes_per_unit": 45,
          "once_per_day": false,
          "checkpoint": false,
          "learning_rate": 0
        }
      ]
    }
  ]
}

minutes_per_unit is how many minutes of focused work yield one unit of
progress.
once_per_day: true when doing the metric more than once on the same day makes
no sense (a daily habit such as "drink 2 l of water", "take the vitamins",
"sleep 8 hours"); its target is then the number of days.
Write every text (start, profile, name, description, unit, dose, warning,
metric names) in the language the user prompt's LANGUAGE line names;
keep JSON keys in English.
''';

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
    final prompt = 'Today is ${today.toIso8601String().substring(0, 10)}.\n\n'
        'My goals:\n$text\n\n'
        '${context.isEmpty ? '' : '$context\n\n'}'
        '${aiLanguageInstruction(aiLanguage(locale))}';
    final raw = await _callWithRetry(cfg, prompt,
        systemPrompt: _objectivesSystemPrompt, maxTokens: 8192);

    final Map<String, dynamic> data;
    try {
      data = jsonDecode(_stripMarkdownFences(raw)) as Map<String, dynamic>;
    } catch (e) {
      throw AiParseException('Invalid JSON in objectives response', raw);
    }
    if (data['objectives'] is! List) {
      throw AiParseException('"objectives" missing or not a list', raw);
    }

    final day = DateTime(today.year, today.month, today.day);
    final result = <Objective>[];
    for (final (i, o) in (data['objectives'] as List).indexed) {
      if (o is! Map || (o['name']?.toString().trim() ?? '').isEmpty) {
        throw AiParseException('Objective $i is malformed', raw);
      }
      var deadline = DateTime.tryParse(o['deadline']?.toString() ?? '');
      deadline = deadline == null
          ? null
          : DateTime(deadline.year, deadline.month, deadline.day);
      if (deadline == null || !deadline.isAfter(day)) {
        deadline = DateTime(day.year, day.month, day.day + 90);
      }

      final rawMetrics = o['metrics'] is List ? o['metrics'] as List : const [];
      final maps = [
        for (final (j, m) in rawMetrics.indexed)
          _parseMetric(m, index: j, raw: raw),
      ];
      applyDose(maps, o['dose_hours'], deadline.difference(day).inDays);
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
          deadline: deadline,
          timePerAction: minutes > 0 ? minutes : 30,
          maxRepsPerDay: map['once_per_day'] == true ? 1 : null,
          learningRate: (map['learning_rate'] as num?)?.toDouble() ?? 0,
        )));
      }
      if (metrics.isEmpty) continue;

      final sequential = o['sequential'] == true && metrics.length > 1;
      final stepped = sequential
          ? () {
              final deadlines = splitStepDeadlines(today, deadline!, [
                for (final m in metrics) m.minutesForReps(0, m.target),
              ]);
              return [
                for (var k = 0; k < metrics.length; k++)
                  metrics[k].copyWith(deadline: deadlines[k]),
              ];
            }()
          : metrics;

      final goal = (o['goal'] as num?)?.toDouble();
      // Why these metrics are enough (and whether the deadline is too
      // tight) stays with the objective, for the user to read.
      final description = [
        for (final key in ['description', 'dose'])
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
        '\nApply the change respecting all rules. Return the COMPLETE updated plan.'
        '\n${_languageLine(ctx)}';
  }

  // ── AI dispatch with retry + timeout ──────────────────────────────────────

  Future<String> _callWithRetry(UserConfig cfg, String prompt,
      {String? systemPrompt, int? maxTokens, List<AiImage> images = const []}) {
    return withRetry(
      () => _callAi(cfg, prompt,
              systemPrompt: systemPrompt, maxTokens: maxTokens, images: images)
          .timeout(
        _timeout,
        onTimeout: () => throw TimeoutException(
          'AI request timed out after ${_timeout.inSeconds}s',
        ),
      ),
    );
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
    if (error is SocketException) {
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
      for (final r in (ctx['indicator_sessions'] as List? ?? const []).cast<Map>())
        if (r['priority'] == true) r['metric_id'],
    };
    double missed(List<UnplacedReps> u) => u
        .where((r) => priority.contains(r.metricId))
        .fold(0.0, (sum, r) => sum + r.reps * r.minutesPerRep);
    double missedAny(List<UnplacedReps> u) =>
        u.fold(0.0, (sum, r) => sum + r.reps * r.minutesPerRep);
    var usual = _placeSessions(blocks, ctx);
    if (ctx['same_day_blocks'] != null && missedAny(usual.$3) > 1e-6) {
      final loose =
          _placeSessions(blocks, {...ctx}..remove('same_day_blocks'));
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
      final pool = goal.fold(
          0.0, (sum, r) => sum + fullShare[r['metric_id'] as int]!);
      final left = shareOut(
          first,
          pool,
          (r) => math.min(
              roomOf(r), extraOf(r) * (r['minutes_per_rep'] as num).toDouble()));
      shareOut(
          goal.where((r) => r['priority'] != true).toList(), left, roomOf);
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
        for (final s in sorted)
          (queues[keyOf(s)]!..moveNext()).current,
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

  static const _exerciseWords = [
    'correr',
    'corre',
    'carrera',
    'gimnasio',
    'gym',
    'pesas',
    'entren',
    'ejercicio',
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
    'flexion',
    'sentadilla',
    'abdominal',
    'cardio',
    'estirami',
    'run',
    'swim',
    'workout',
    'train',
    'exercise',
    'walk',
    'push-up',
  ];
  static const _learningWords = [
    'leer',
    'lectura',
    'libro',
    'página',
    'pagina',
    'capítulo',
    'capitulo',
    'estudi',
    'aprend',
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
    'curso',
    'clase',
    'ajedrez',
    'problema',
    'ejercicios de',
    'repasar',
    'practicar',
    'read',
    'study',
    'learn',
    'chess',
    'course',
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
  /// its name and action description: exercise, learning, creative, or
  /// work by default.
  static ActionType _guessAction(_SessionSpec s) {
    final text = '${s.name} ${s.label}'.toLowerCase();
    bool any(List<String> words) => words.any(text.contains);
    if (any(_exerciseWords)) return ActionType.exercise;
    if (any(_creativeWords)) return ActionType.creative;
    if (any(_learningWords)) return ActionType.learning;
    return ActionType.work;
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
    return s.trim();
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
