import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../l10n/l10n.dart';
import '../services/auth_service.dart';
import '../services/server_status.dart';
import '../services/sync_crypto.dart';
import 'sync_status_row.dart';
import '../theme/app_metrics.dart';

/// Settings' "Sync encryption" card: create the sync key on the first
/// device (a generated recovery code, or the user's own passphrase), enter
/// it on the others, see its fingerprint, or remove it from this device.
/// Needs a signed-in account, since the account id salts the key.
class SyncKeyCard extends StatefulWidget {
  const SyncKeyCard({super.key, required this.auth, SyncCrypto? crypto})
      : _crypto = crypto;
  final AuthService auth;
  final SyncCrypto? _crypto;

  @override
  State<SyncKeyCard> createState() => _SyncKeyCardState();
}

class _SyncKeyCardState extends State<SyncKeyCard> {
  late final SyncCrypto _crypto = widget._crypto ?? SyncCrypto.instance;
  bool _busy = false;

  /// The last failed attempt to set the key, shown as an error row until
  /// the next attempt starts.
  String? _error;

  @override
  void initState() {
    super.initState();
    widget.auth.account.addListener(_loadKey);
    _loadKey();
  }

  @override
  void dispose() {
    widget.auth.account.removeListener(_loadKey);
    super.dispose();
  }

  void _loadKey() => _crypto.load(widget.auth.account.value?.id);

  /// [create]: first device, the field starts with a new recovery code and
  /// must be confirmed as saved. Otherwise: enter the existing one.
  Future<void> _openDialog(Account account, {required bool create}) async {
    final l = context.l10n;
    final secret = await showDialog<String>(
      context: context,
      builder: (_) => _SyncKeyDialog(create: create),
    );
    if (secret == null || !mounted) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await _crypto.setPassphrase(account.id, secret);
    } on SyncKeyException catch (e) {
      _fail(e.error == SyncKeyError.tooShort
          ? l.syncKeyTooShort(SyncCrypto.minPassphrase)
          : l.syncKeyError);
    } catch (e) {
      debugPrint('SyncKeyCard.setPassphrase failed: $e');
      _fail(l.syncKeyError);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _fail(String message) {
    if (mounted) setState(() => _error = message);
  }

  Future<void> _remove() async {
    final l = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l.syncKeyRemove),
        content: Text(l.syncKeyRemoveConfirm),
        actions: [
          TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(l.cancel)),
          TextButton(
              style: TextButton.styleFrom(
                  foregroundColor: Theme.of(dialogContext).colorScheme.error),
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(l.syncKeyRemove)),
        ],
      ),
    );
    if (confirmed == true) await _crypto.forget();
  }

  Widget _errorRow() => _error == null
      ? const SizedBox.shrink()
      : Padding(
          padding: const EdgeInsets.fromLTRB(
              AppSpace.lg, 0, AppSpace.lg, AppSpace.sm),
          child: SyncStatusRow(
            leading: const Icon(Icons.error_outline),
            text: _error!,
            tone: SyncTone.error,
          ),
        );

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final cs = Theme.of(context).colorScheme;
    final title = Text('🔐 ${l.syncKeyTitle}',
        style: const TextStyle(fontWeight: FontWeight.bold));
    return Card(
        child: ValueListenableBuilder<Account?>(
      valueListenable: widget.auth.account,
      builder: (context, account, _) {
        if (account == null) {
          return ListTile(
            title: title,
            subtitle: SyncStatusRow(
              leading: const Icon(Icons.person_off_outlined),
              text: l.syncKeySignedOut,
            ),
          );
        }
        return ValueListenableBuilder<SyncKeyInfo?>(
          valueListenable: _crypto.key,
          builder: (context, info, _) {
            if (_busy) {
              return ListTile(
                title: title,
                subtitle: SyncStatusRow(
                  leading: const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2)),
                  text: l.syncKeyDeriving,
                  tone: SyncTone.busy,
                ),
              );
            }
            if (info == null || info.accountId != account.id) {
              return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ListTile(
                      title: title,
                      subtitle: SyncStatusRow(
                        leading: const Icon(Icons.key_off_outlined),
                        text: l.syncKeyNone,
                      ),
                    ),
                    const _KeyOfflineRow(),
                    _errorRow(),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(
                          AppSpace.sm, 0, AppSpace.sm, AppSpace.sm),
                      child: Wrap(spacing: 8, children: [
                        ElevatedButton(
                            onPressed: () => _openDialog(account, create: true),
                            child: Text(l.syncKeyCreate)),
                        TextButton(
                            onPressed: () =>
                                _openDialog(account, create: false),
                            child: Text(l.syncKeyEnter)),
                      ]),
                    ),
                  ]);
            }
            return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ListTile(
                    title: title,
                    subtitle: SyncStatusRow(
                      leading: const Icon(Icons.verified_outlined),
                      text: l.syncKeyActive(info.fingerprint),
                      tone: SyncTone.ok,
                    ),
                  ),
                  const _KeyOfflineRow(),
                  if (!info.persisted)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(
                          AppSpace.lg, 0, AppSpace.lg, AppSpace.sm),
                      child: SyncStatusRow(
                        leading: const Icon(Icons.warning_amber_rounded),
                        text: l.syncKeyMemoryOnly,
                        tone: SyncTone.error,
                      ),
                    ),
                  _errorRow(),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                        AppSpace.sm, 0, AppSpace.sm, AppSpace.sm),
                    child: TextButton(
                      style: TextButton.styleFrom(foregroundColor: cs.error),
                      onPressed: _remove,
                      child: Text(l.syncKeyRemove),
                    ),
                  ),
                ]);
          },
        );
      },
    ));
  }
}

/// Shown while the server can't be reached. Setting up or keeping the key
/// works offline, so this is a neutral note, not an error: the key stays on
/// this device and is used once sync resumes.
class _KeyOfflineRow extends StatelessWidget {
  const _KeyOfflineRow();

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return ValueListenableBuilder<bool>(
      valueListenable: ServerStatus.instance.offline,
      builder: (context, offline, _) => offline
          ? Padding(
              padding: const EdgeInsets.fromLTRB(
                  AppSpace.lg, 0, AppSpace.lg, AppSpace.sm),
              child: SyncStatusRow(
                leading: const Icon(Icons.cloud_off_outlined),
                text: l.syncKeyOffline,
              ),
            )
          : const SizedBox.shrink(),
    );
  }
}

/// Asks for the recovery code or passphrase; pops it, or null on cancel.
class _SyncKeyDialog extends StatefulWidget {
  const _SyncKeyDialog({required this.create});
  final bool create;

  @override
  State<_SyncKeyDialog> createState() => _SyncKeyDialogState();
}

class _SyncKeyDialogState extends State<_SyncKeyDialog> {
  late final _ctrl = TextEditingController(
      text: widget.create ? SyncCrypto.newRecoveryCode() : '');
  bool _saved = false;

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  bool get _longEnough =>
      SyncCrypto.normalize(_ctrl.text).length >= SyncCrypto.minPassphrase;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final canSave = _longEnough && (!widget.create || _saved);
    return AlertDialog(
      title: Text(widget.create ? l.syncKeyCreate : l.syncKeyEnter),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.create
                ? l.syncKeyCreateIntro(SyncCrypto.minPassphrase)
                : l.syncKeyEnterIntro),
            const SizedBox(height: AppSpace.md),
            TextField(
              controller: _ctrl,
              autocorrect: false,
              enableSuggestions: false,
              autofocus: !widget.create,
              style: const TextStyle(fontFamily: 'monospace'),
              decoration: InputDecoration(
                labelText: l.syncKeyField,
                errorText: _ctrl.text.isEmpty || _longEnough
                    ? null
                    : l.syncKeyTooShort(SyncCrypto.minPassphrase),
                suffixIcon: widget.create
                    ? IconButton(
                        tooltip: l.syncKeyCopy,
                        constraints:
                            const BoxConstraints(minWidth: 48, minHeight: 48),
                        visualDensity: VisualDensity.standard,
                        style: IconButton.styleFrom(
                            tapTargetSize: MaterialTapTargetSize.padded),
                        icon: const Icon(Icons.copy),
                        onPressed: () async {
                          final messenger = ScaffoldMessenger.of(context);
                          await Clipboard.setData(
                              ClipboardData(text: _ctrl.text.trim()));
                          messenger.showSnackBar(
                              SnackBar(content: Text(l.syncKeyCopied)));
                        },
                      )
                    : null,
              ),
              onChanged: (_) => setState(() {}),
            ),
            if (widget.create)
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
                value: _saved,
                title: Text(l.syncKeySavedCheck),
                onChanged: (v) => setState(() => _saved = v ?? false),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l.cancel)),
        TextButton(
            onPressed:
                canSave ? () => Navigator.of(context).pop(_ctrl.text) : null,
            child: Text(l.save)),
      ],
    );
  }
}
