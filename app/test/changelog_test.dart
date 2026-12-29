// The bundled changelog must describe the version being built: the release
// workflow refuses to publish a version without an entry (see
// .github/workflows/android-release.yml).
import 'dart:io';

import 'package:ai_calendar/services/changelog.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('the newest entry is pubspec.yaml\'s version, in all 24 languages',
      () {
    final pubspec = File('pubspec.yaml').readAsStringSync();
    final version =
        RegExp(r'^version:\s*([^+\s]+)', multiLine: true).firstMatch(pubspec)!;
    final entries =
        Changelog.parse(File('assets/changelog.json').readAsStringSync());
    expect(entries.first.version, version.group(1));
    expect(entries.first.text.length, 24);
    expect(entries.first.text.values.every((t) => t.trim().isNotEmpty), isTrue);
  });
}
