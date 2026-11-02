import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../l10n/l10n.dart';
import '../services/billing_service.dart';
import '../services/changelog.dart';

/// "What's new": the bundled changelog (`assets/changelog.json`, shared with
/// the website), newest first, in the app's language with English as the
/// fallback. Reached from Settings.
class ChangelogScreen extends StatefulWidget {
  const ChangelogScreen({super.key, this.load = Changelog.load});

  /// Reads the entries; tests can pass their own.
  final Future<List<ChangelogEntry>> Function() load;

  @override
  State<ChangelogScreen> createState() => _ChangelogScreenState();
}

class _ChangelogScreenState extends State<ChangelogScreen> {
  late Future<List<ChangelogEntry>> _entries = widget.load();

  void _retry() => setState(() => _entries = widget.load());

  /// The website's changelog page in [languageCode]; English pages have no
  /// language prefix.
  static Uri webChangelogUrl(String languageCode) => Uri.parse(
      languageCode == 'en'
          ? 'https://duastella.com/changelog'
          : 'https://duastella.com/$languageCode/changelog');

  Future<void> _openWebsite(String languageCode) async {
    final messenger = ScaffoldMessenger.of(context);
    final error = context.l10n.eventsSuggestedOpenError;
    try {
      await BillingService.instance
          .openExternalUrl(webChangelogUrl(languageCode));
    } on BillingException {
      messenger.showSnackBar(SnackBar(content: Text(error)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l.settingsWhatsNew)),
      body: FutureBuilder<List<ChangelogEntry>>(
        future: _entries,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  Text(l.changelogLoadError, textAlign: TextAlign.center),
                  const SizedBox(height: 12),
                  OutlinedButton(onPressed: _retry, child: Text(l.retry)),
                ]),
              ),
            );
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final languageCode = Localizations.localeOf(context).languageCode;
          final dateFormat = DateFormat.yMMMd(context.dateLocale);
          final entries = snapshot.data!;
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: entries.length + 1,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, i) {
              if (i == entries.length) {
                return Center(
                  child: TextButton.icon(
                    onPressed: () => _openWebsite(languageCode),
                    icon: const Icon(Icons.open_in_new),
                    label: Text(l.changelogViewOnWebsite),
                  ),
                );
              }
              final entry = entries[i];
              final theme = Theme.of(context);
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        Text(entry.version,
                            style: theme.textTheme.titleMedium
                                ?.copyWith(fontWeight: FontWeight.bold)),
                        const Spacer(),
                        Text(dateFormat.format(entry.date),
                            style: theme.textTheme.bodySmall),
                      ]),
                      const SizedBox(height: 8),
                      Text(entry.textFor(languageCode)),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
