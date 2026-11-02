import 'dart:convert';

import 'package:flutter/services.dart';

/// One release in the changelog: its version, date and text in each of the
/// 24 language codes.
class ChangelogEntry {
  final String version;
  final DateTime date;
  final Map<String, String> text;

  const ChangelogEntry({
    required this.version,
    required this.date,
    required this.text,
  });

  factory ChangelogEntry.fromJson(Map<String, dynamic> json) => ChangelogEntry(
        version: json['version'] as String,
        date: DateTime.parse(json['date'] as String),
        text: (json['text'] as Map<String, dynamic>)
            .map((code, value) => MapEntry(code, value as String)),
      );

  /// The text in [languageCode] (`es`, `de`…), else English.
  String textFor(String languageCode) =>
      text[languageCode] ?? text['en'] ?? '';
}

/// The changelog in `assets/changelog.json`, the same file
/// `website/build.js` reads for the website, so the app keeps no copy of the
/// entries.
class Changelog {
  static const asset = 'assets/changelog.json';

  /// Parses the file's JSON into its entries, newest first.
  static List<ChangelogEntry> parse(String source) {
    final json = jsonDecode(source) as Map<String, dynamic>;
    final entries = (json['entries'] as List)
        .map((e) => ChangelogEntry.fromJson(e as Map<String, dynamic>))
        .toList()
      ..sort((a, b) => b.date.compareTo(a.date));
    return entries;
  }

  /// Reads the bundled changelog, newest first.
  static Future<List<ChangelogEntry>> load({AssetBundle? bundle}) async =>
      parse(await (bundle ?? rootBundle).loadString(asset));
}
