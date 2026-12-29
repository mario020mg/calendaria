// Sums up the tree check's grades (out/*.grade.json, written by
// tree_check_test.dart): one line per input, each checklist item and the
// total out of 20, then the average per item over all inputs.
//   dart run tool/tree_check/scores.dart
import 'dart:convert';
import 'dart:io';

const _items = [
  'goals',
  'own_words',
  'useful',
  'no_repeats',
  'alike',
  'counts',
  'order',
  'dates',
  'enough',
  'plain',
];

void main() {
  final files = Directory('tool/tree_check/out')
      .listSync()
      .whereType<File>()
      .where((f) => f.path.endsWith('.grade.json'))
      .toList()
    ..sort((a, b) => a.path.compareTo(b.path));
  final sums = {for (final i in _items) i: 0.0};
  var n = 0;
  var total = 0.0;
  stdout.writeln('${'input'.padRight(18)} ${[
    for (final i in _items) i.substring(0, 5).padLeft(5)
  ].join(' ')}  total');
  for (final f in files) {
    final name = f.uri.pathSegments.last.replaceAll('.grade.json', '');
    final raw = f
        .readAsStringSync()
        .replaceAll(RegExp(r'^```(json)?', multiLine: true), '')
        .trim();
    Map<String, dynamic> scores;
    List worst;
    try {
      final j = jsonDecode(raw) as Map<String, dynamic>;
      scores = (j['scores'] as Map).cast<String, dynamic>();
      worst = j['worst'] as List? ?? const [];
    } catch (_) {
      stdout.writeln('${name.padRight(18)} (unreadable grade)');
      continue;
    }
    var sum = 0.0;
    final cells = <String>[];
    for (final i in _items) {
      final v = (scores[i] as num?)?.toDouble() ?? 0;
      sums[i] = sums[i]! + v;
      sum += v;
      cells.add(v.toStringAsFixed(0).padLeft(5));
    }
    n++;
    total += sum;
    stdout.writeln('${name.padRight(18)} ${cells.join(' ')}  '
        '${sum.toStringAsFixed(0).padLeft(2)}/20');
    for (final w in worst) {
      stdout.writeln('    - $w');
    }
  }
  if (n == 0) return;
  stdout.writeln('\n${'average'.padRight(18)} ${[
    for (final i in _items) (sums[i]! / n).toStringAsFixed(1).padLeft(5)
  ].join(' ')}  ${(total / n).toStringAsFixed(1)}/20');
}
