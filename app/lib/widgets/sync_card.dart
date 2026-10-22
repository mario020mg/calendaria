import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../l10n/l10n.dart';
import '../services/sync_service.dart';
import '../theme/app_theme.dart';

/// Settings' "Sync" card: the on/off switch for multi-device sync, the last
/// sync time, "Sync now", changes still waiting to be sent, and why sync
/// can't run (signed out, no key, offline, wrong key, server errors).
class SyncCard extends StatelessWidget {
  const SyncCard({super.key, SyncService? sync}) : _sync = sync;
  final SyncService? _sync;

  String? _problemText(AppLocalizations l, SyncStatus s) =>
      switch (s.problem) {
        null => null,
        SyncProblem.signedOut => l.syncSignedOut,
        SyncProblem.noKey => l.syncNeedsKey,
        SyncProblem.offline => l.syncOffline,
        SyncProblem.wrongKey => l.syncWrongKey(s.undecryptable),
        SyncProblem.storageFull => l.syncStorageFull,
        SyncProblem.server => l.syncServerError,
      };

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final sync = _sync ?? SyncService.instance;
    return Card(
        child: ValueListenableBuilder<SyncStatus>(
      valueListenable: sync.status,
      builder: (context, s, _) {
        final problem = _problemText(l, s);
        // Without an account or key there is nothing to sync yet.
        final blocked = s.problem == SyncProblem.signedOut ||
            s.problem == SyncProblem.noKey;
        final last = s.lastSync == null
            ? l.syncNever
            : l.syncLastSync(DateFormat.yMMMd(context.dateLocale)
                .add_Hm()
                .format(s.lastSync!));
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
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(s.syncing ? l.syncSyncing : last),
                    if (s.pending > 0 && !blocked) Text(l.syncPending(s.pending)),
                    if (problem != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(problem,
                            style: TextStyle(
                                color: s.problem == SyncProblem.offline ||
                                        blocked
                                    ? AppColors.onBg
                                    : AppColors.error)),
                      ),
                  ]),
            ),
          if (s.enabled)
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
              child: TextButton(
                onPressed: s.syncing || blocked ? null : sync.syncNow,
                child: Text(l.syncNow),
              ),
            ),
        ]);
      },
    ));
  }
}
