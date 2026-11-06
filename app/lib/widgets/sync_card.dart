import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../l10n/l10n.dart';
import '../services/sync_service.dart';
import 'sync_status_row.dart';
import '../theme/app_metrics.dart';

/// Settings' "Sync" card: the on/off switch for multi-device sync, the last
/// sync time, "Sync now", changes still waiting to be sent, and why sync
/// can't run (signed out, no key, offline, wrong key, server errors).
class SyncCard extends StatelessWidget {
  const SyncCard({super.key, SyncService? sync}) : _sync = sync;
  final SyncService? _sync;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final sync = _sync ?? SyncService.instance;
    return Card(
        child: ValueListenableBuilder<SyncStatus>(
      valueListenable: sync.status,
      builder: (context, s, _) {
        // Without an account or key there is nothing to sync yet.
        final blocked = s.problem == SyncProblem.signedOut ||
            s.problem == SyncProblem.noKey;
        final last = s.lastSync == null
            ? l.syncNever
            : l.syncLastSync(DateFormat.yMMMd(context.dateLocale)
                .add_Hm()
                .format(s.lastSync!));
        final pending =
            s.pending > 0 && !blocked ? l.syncPending(s.pending) : null;
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          SwitchListTile(
            title: Text('🔄 ${l.syncTitle}',
                style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(l.syncSwitchHint),
            value: s.enabled,
            onChanged: (v) => sync.setEnabled(v),
          ),
          if (s.enabled)
            Padding(
              padding: const EdgeInsets.fromLTRB(
                  AppSpace.lg, 0, AppSpace.lg, AppSpace.sm),
              child: _status(s, l, last, pending),
            ),
          if (s.enabled)
            Padding(
              padding: const EdgeInsets.fromLTRB(
                  AppSpace.sm, 0, AppSpace.sm, AppSpace.sm),
              child: TextButton.icon(
                onPressed: s.syncing || blocked ? null : sync.syncNow,
                icon: s.syncing
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2))
                    : const Icon(Icons.sync),
                label: Text(l.syncNow),
              ),
            ),
        ]);
      },
    ));
  }

  /// One icon, colour and line per state. Syncing wins over an older problem.
  Widget _status(
      SyncStatus s, AppLocalizations l, String last, String? pending) {
    final (IconData icon, SyncTone tone, String text) = switch (s.problem) {
      _ when s.syncing => (Icons.sync, SyncTone.busy, l.syncSyncing),
      null => (Icons.check_circle_outline, SyncTone.ok, last),
      SyncProblem.offline => (
          Icons.cloud_off_outlined,
          SyncTone.neutral,
          l.syncOffline
        ),
      SyncProblem.signedOut => (
          Icons.person_off_outlined,
          SyncTone.neutral,
          l.syncSignedOut
        ),
      SyncProblem.noKey => (
          Icons.key_off_outlined,
          SyncTone.neutral,
          l.syncNeedsKey
        ),
      SyncProblem.wrongKey => (
          Icons.error_outline,
          SyncTone.error,
          l.syncWrongKey(s.undecryptable)
        ),
      SyncProblem.storageFull => (
          Icons.error_outline,
          SyncTone.error,
          l.syncStorageFull
        ),
      SyncProblem.server => (
          Icons.error_outline,
          SyncTone.error,
          l.syncServerError
        ),
    };
    return SyncStatusRow(
      leading: Icon(icon),
      text: text,
      tone: tone,
      detail: pending,
    );
  }
}
