import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// What a sync status line is about, which sets its colour: [busy] while
/// something runs, [ok] when all is well, [neutral] when sync is simply not
/// possible yet (signed out, no key, offline), [error] for a failure.
enum SyncTone { busy, ok, neutral, error }

/// The one styled status line the sync cards show: an icon (or spinner), a
/// coloured line of text, and an optional quieter line under it. Only the
/// [SyncTone.error] tone gets a background (`errorContainer`).
class SyncStatusRow extends StatelessWidget {
  const SyncStatusRow({
    super.key,
    required this.leading,
    required this.text,
    this.tone = SyncTone.neutral,
    this.detail,
  });

  final Widget leading;
  final String text;
  final SyncTone tone;
  final String? detail;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final color = switch (tone) {
      SyncTone.busy => cs.primary,
      SyncTone.ok => AppStatusColors.of(context).success,
      SyncTone.neutral => cs.onSurfaceVariant,
      SyncTone.error => cs.error,
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: tone == SyncTone.error ? cs.errorContainer : null,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconTheme.merge(
            data: IconThemeData(color: color, size: 20),
            child: leading,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(text,
                    style:
                        TextStyle(color: color, fontWeight: FontWeight.w600)),
                if (detail != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(detail!,
                        style: TextStyle(color: cs.onSurfaceVariant)),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
