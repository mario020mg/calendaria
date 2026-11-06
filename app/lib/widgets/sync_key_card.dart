import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../l10n/l10n.dart';
import '../services/auth_service.dart';
import '../services/sync_crypto.dart';
import '../theme/app_theme.dart';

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
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _busy = true);
    try {
      await _crypto.setPassphrase(account.id, secret);
    } on SyncKeyException catch (e) {
      messenger.showSnackBar(SnackBar(
          content: Text(e.error == SyncKeyError.tooShort
              ? l.syncKeyTooShort(SyncCrypto.minPassphrase)
              : l.syncKeyError)));
    } catch (e) {
      debugPrint('SyncKeyCard.setPassphrase failed: $e');
      messenger.showSnackBar(SnackBar(content: Text(l.syncKeyError)));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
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
              style: TextButton.styleFrom(foregroundColor: AppColors.error),
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(l.syncKeyRemove)),
        ],
      ),
    );
    if (confirmed == true) await _crypto.forget();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final title = Text('🔐 ${l.syncKeyTitle}',
        style: const TextStyle(fontWeight: FontWeight.bold));
    return Card(
        child: ValueListenableBuilder<Account?>(
      valueListenable: widget.auth.account,
      builder: (context, account, _) {
        if (account == null) {
          return ListTile(title: title, subtitle: Text(l.syncKeySignedOut));
        }
        return ValueListenableBuilder<SyncKeyInfo?>(
          valueListenable: _crypto.key,
          builder: (context, info, _) {
            if (_busy) {
              return ListTile(
                title: title,
                subtitle: Text(l.syncKeyDeriving),
                trailing: const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2)),
              );
            }
            if (info == null || info.accountId != account.id) {
              return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ListTile(title: title, subtitle: Text(l.syncKeyNone)),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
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
                      subtitle: Text(l.syncKeyActive(info.fingerprint))),
                  if (!info.persisted)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text(l.syncKeyMemoryOnly,
                          style: const TextStyle(color: AppColors.error)),
                    ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
                    child: TextButton(
                      style: TextButton.styleFrom(
                          foregroundColor: AppColors.error),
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
            const SizedBox(height: 12),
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
