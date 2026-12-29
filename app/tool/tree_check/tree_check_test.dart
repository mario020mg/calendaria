// Runs goal texts through the app's real goal builder (generateObjectives,
// with its breakdown and indicator phases) against a live model, and writes
// each goal tree as plain text, so the trees can be read and judged.
//
// Not part of the normal tests (it lives outside test/ and costs API calls):
//   flutter test tool/tree_check/tree_check_test.dart
// Claude models run through the signed-in `claude` CLI; for OpenAI models
// the key comes from tool/tree_check/.key or OPENAI_API_KEY.
// Optional: TREE_MODEL (default claude-sonnet-5-5), TREE_INPUT (one file in
// inputs/; default all), TREE_LANG (default es).
import 'dart:async';
import 'dart:io';
import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:ai_calendar/models/models.dart';
import 'package:ai_calendar/services/ai_service.dart';

class _LiveAi extends AiService {
  _LiveAi(this.key, this.model, this.log);
  final String key;
  final String model;
  final IOSink log;
  final _provider = OpenAIProvider(http.Client());
  int calls = 0;

  // Claude models go through the Claude Code CLI (`claude -p`, signed in
  // on this machine), a few at a time; others through OpenAI with [key].
  static const _maxRunning = 6;
  int _running = 0;

  Future<String> _claude(String prompt, String systemPrompt) async {
    while (_running >= _maxRunning) {
      await Future<void>.delayed(const Duration(milliseconds: 200));
    }
    _running++;
    try {
      final p = await Process.start(
          'claude',
          [
            '-p',
            '--model',
            model,
            '--system-prompt',
            systemPrompt,
            '--tools',
            '',
            '--no-session-persistence',
            '--setting-sources',
            '',
            '--strict-mcp-config',
            '--disable-slash-commands',
            '--effort',
            'low',
          ],
          workingDirectory: Directory.systemTemp.path);
      p.stdin.write(prompt);
      await p.stdin.close();
      final out = p.stdout.transform(const SystemEncoding().decoder).join();
      final err = p.stderr.transform(const SystemEncoding().decoder).join();
      final code =
          await p.exitCode.timeout(const Duration(seconds: 240), onTimeout: () {
        p.kill();
        return -1;
      });
      if (code != 0) throw Exception('claude exited $code: ${await err}');
      return (await out).trim();
    } finally {
      _running--;
    }
  }

  @override
  Future<String> callModel(UserConfig cfg, String prompt,
      {required String systemPrompt, required int maxTokens}) async {
    final n = ++calls;
    String answer = '';
    for (var attempt = 1;; attempt++) {
      try {
        answer = model.startsWith('claude')
            ? await _claude(prompt, systemPrompt)
            : await _provider
                .complete(
                    systemPrompt: systemPrompt,
                    userPrompt: prompt,
                    model: model,
                    apiKey: key,
                    maxTokens: maxTokens)
                .timeout(const Duration(seconds: 180));
        break;
      } catch (e) {
        log.writeln('=== CALL $n failed (attempt $attempt): $e\n');
        if (attempt == 3) rethrow;
      }
    }
    final head = systemPrompt.trim().split('\n').first;
    log.writeln('=== CALL $n ($head)\n$prompt\n--- ANSWER\n$answer\n');
    return answer;
  }
}

/// The fixed checklist every tree is graded on, the same for any goal, so
/// a change counts only if it helps across all the inputs. Each item 0-2.
const _graderPrompt = '''
You grade the plans an app made from a user's text. You get the user's
text and the plans (one per goal: a tree of steps, each with how many
units and minutes per unit). Score each item 0 (bad), 1 (so-so) or 2
(good), the same way for any kind of goal:
1 goals: every goal the user wrote is there, none merged, none invented.
2 own_words: the user's own lists, numbers and order are used.
3 useful: every step moves the user towards the goal; no planning,
  tracking, reminders, paperwork (booking, fees, dates, instructions,
  handing in) or getting-there steps.
4 no_repeats: no two steps say the same thing.
5 alike: parts of the same kind (subjects, rooms, chapters) get the same
  kind of steps; none left as one bare step next to detailed mates.
6 counts: steps count content or results, never hours or sessions, and
  the numbers are realistic for the deadline.
7 order: steps that must come one after another (the user said "in this
  order", or each needs the one before) are marked IN ORDER; things done
  side by side are not. 2 when nothing needs an order.
8 dates: parts with their own earlier date in the user's text (a first
  semester, an earlier exam) are due earlier. 2 when none have one.
9 enough: doing every step would very likely reach the goal.
10 plain: plain everyday words, no jargon.
Return ONLY this JSON:
{"scores": {"goals": 0, "own_words": 0, "useful": 0, "no_repeats": 0, "alike": 0, "counts": 0, "order": 0, "dates": 0, "enough": 0, "plain": 0}, "worst": ["", ""]}
- worst: the 1 to 3 worst problems, each one short sentence naming the
  step or part.
''';

String _num(double v) =>
    v == v.roundToDouble() ? v.toInt().toString() : v.toStringAsFixed(2);

const _leafKey = '\u0000';

/// The tree drawn top-down: the goal, its joins, then each indicator.
String _tree(Objective o) {
  String date(DateTime d) => d.toIso8601String().substring(0, 10);
  final b = StringBuffer()
    ..writeln('GOAL: ${o.name}  (${_num(o.goal)} ${o.unit}, '
        'deadline ${date(o.deadline)}'
        '${o.sequential ? ', IN ORDER: one step after another, as listed' : ''})')
    ..writeln('  ${o.description}');
  final root = <String, dynamic>{};
  for (final m in o.metrics) {
    var node = root;
    for (final g in m.groups.reversed) {
      node = node.putIfAbsent(g, () => <String, dynamic>{})
          as Map<String, dynamic>;
    }
    (node.putIfAbsent(_leafKey, () => <Metric>[]) as List).add(m);
  }
  void draw(Map<String, dynamic> node, String pad) {
    for (final m in (node[_leafKey] as List? ?? const [])) {
      final mm = m as Metric;
      final steps = mm.milestones.map((s) => s.title).join(' | ');
      final cap = mm.maxRepsPerDay == null
          ? ''
          : ', max ${_num(mm.maxRepsPerDay!)}/day';
      final due = o.sequential || mm.deadline != o.deadline
          ? ', due ${date(mm.deadline)}'
          : '';
      b
        ..writeln('$pad* ${mm.name}: ${_num(mm.target)} ${mm.unit}, '
            '${_num(mm.timePerAction)} min/rep$cap$due')
        ..writeln('$pad    do: ${mm.actionDescription}')
        ..writeln('$pad    steps: $steps');
    }
    for (final e in node.entries) {
      if (e.key == _leafKey) continue;
      b.writeln('$pad[${e.key}]');
      draw(e.value as Map<String, dynamic>, '$pad    ');
    }
  }

  if (o.sequential) {
    // In order: the steps as the user will meet them, one after another.
    for (final (i, m) in o.metrics.indexed) {
      final way = m.groups.reversed.join(' > ');
      b.writeln('  ${i + 1}. ${way.isEmpty ? '' : '[$way] '}${m.name}: '
          '${_num(m.target)} ${m.unit}, ${_num(m.timePerAction)} min/rep, '
          'due ${date(m.deadline)}');
    }
  } else {
    draw(root, '  ');
  }
  return b.toString();
}

void main() {
  // The key from tool/tree_check/.key (git-ignored), or OPENAI_API_KEY.
  final keyFile = File('tool/tree_check/.key');
  final key = keyFile.existsSync()
      ? keyFile.readAsStringSync().trim()
      : Platform.environment['OPENAI_API_KEY'] ?? '';
  // The server's default Anthropic model (AI_MODEL in server/src/config.js).
  final model = Platform.environment['TREE_MODEL'] ?? 'claude-sonnet-5-5';
  final only = Platform.environment['TREE_INPUT'];
  final lang = Platform.environment['TREE_LANG'] ?? 'es';
  final dir = Directory('tool/tree_check/inputs');
  final outDir = Directory('tool/tree_check/out')..createSync();
  final inputs = dir.listSync().whereType<File>().where((f) =>
      f.path.endsWith('.txt') && (only == null || f.path.endsWith(only)));

  for (final input in inputs) {
    final name = input.uri.pathSegments.last.replaceAll('.txt', '');
    test(name, () async {
      if (!model.startsWith('claude')) {
        expect(key, isNotEmpty, reason: 'OPENAI_API_KEY is not set');
      }
      final log = File('${outDir.path}/$name.calls.txt').openWrite();
      final ai = _LiveAi(key, model, log);
      final watch = Stopwatch()..start();
      final goals = await ai.generateObjectives(
          text: input.readAsStringSync(),
          cfg: const UserConfig(),
          locale: Locale(lang));
      final out = StringBuffer('INPUT: $name   MODEL: $model   '
          'CALLS: ${ai.calls}   TIME: ${watch.elapsed.inSeconds}s\n\n');
      for (final o in goals) {
        out.writeln(_tree(o));
      }
      File('${outDir.path}/$name.tree.txt').writeAsStringSync(out.toString());
      await log.close();

      // Graded by a stronger model on the fixed checklist (TREE_GRADER=none
      // to skip). Its answer goes to out/<name>.grade.json.
      final grader = Platform.environment['TREE_GRADER'] ?? 'claude-opus-5-5';
      if (grader != 'none') {
        final judge = _LiveAi(key, grader, IOSink(StreamController()));
        final answer = await judge._claude(
            'The plans are written in the app\'s language ($lang) on '
            'purpose, whatever language the user wrote in: never mark '
            'that down.\n\nUSER TEXT:\n${input.readAsStringSync()}'
            '\n\nPLANS:\n$out',
            _graderPrompt);
        File('${outDir.path}/$name.grade.json').writeAsStringSync(answer);
      }
    }, timeout: const Timeout(Duration(minutes: 30)));
  }
}
