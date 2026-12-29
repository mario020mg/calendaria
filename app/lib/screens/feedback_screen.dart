import 'dart:convert';

import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../services/feedback_info.dart';
import '../services/feedback_service.dart';
import '../services/support_contact.dart';

/// Sends a report to the server through [FeedbackService].
typedef SendFeedback = Future<int?> Function({
  required FeedbackType type,
  required String message,
  String? email,
  Map<String, Object?>? app,
  Map<String, Object?>? device,
  Map<String, Object?>? settings,
});

/// "Send feedback / Report a problem", reached from Settings: a type choice,
/// a required message (empty or whitespace-only is refused), an optional
/// reply email, an opt-in checkbox (off) for the anonymised plan settings,
/// a preview of exactly what is attached (always the app version and device,
/// plus the settings when ticked) and a send button. While sending the
/// button shows a spinner; then a success or error message appears under it.
class FeedbackScreen extends StatefulWidget {
  const FeedbackScreen({
    super.key,
    this.send,
    this.attachments,
    this.settingsSummary,
  });

  /// Sends the report; tests can pass their own. Defaults to
  /// [FeedbackService.instance].
  final SendFeedback? send;

  /// The app and device blocks; defaults to [FeedbackInfo.attachments].
  final Future<FeedbackAttachments> Function()? attachments;

  /// The opt-in settings summary for a language code; defaults to
  /// [FeedbackInfo.settingsSummary].
  final Future<Map<String, Object?>> Function(String languageCode)?
      settingsSummary;

  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  final _formKey = GlobalKey<FormState>();
  final _message = TextEditingController();
  final _email = TextEditingController();
  FeedbackType _type = FeedbackType.feedback;
  bool _sending = false;

  /// `true` after a successful send, `false` after a failed one, `null`
  /// before the first try or while editing again.
  bool? _sent;

  /// The app and device blocks, always attached.
  late final Future<FeedbackAttachments> _attachments =
      (widget.attachments ?? FeedbackInfo.attachments)();
  FeedbackAttachments? _loaded;

  /// Whether the plan-settings summary goes along; off until ticked.
  bool _withSettings = false;
  Map<String, Object?>? _settings;

  @override
  void initState() {
    super.initState();
    _attachments.then((a) {
      if (mounted) setState(() => _loaded = a);
    });
  }

  @override
  void dispose() {
    _message.dispose();
    _email.dispose();
    super.dispose();
  }

  Future<void> _toggleSettings(bool on) async {
    setState(() => _withSettings = on);
    if (!on || _settings != null) return;
    final language = Localizations.localeOf(context).languageCode;
    try {
      final summary = await (widget.settingsSummary ??
          FeedbackInfo.settingsSummary)(language);
      if (mounted) setState(() => _settings = summary);
    } catch (e) {
      debugPrint('FeedbackScreen settings summary failed: $e');
      if (mounted) setState(() => _withSettings = false);
    }
  }

  /// Exactly what goes along with the message, as the preview shows it.
  Map<String, Object?> _attached() => {
        if (_loaded != null) 'app': _loaded!.app,
        if (_loaded != null) 'device': _loaded!.device,
        if (_withSettings && _settings != null) 'settings': _settings,
      };

  Future<void> _submit() async {
    if (_sending || !_formKey.currentState!.validate()) return;
    // Sending before the summary loaded would send something the preview
    // didn't show.
    if (_withSettings && _settings == null) return;
    setState(() {
      _sending = true;
      _sent = null;
    });
    final send = widget.send ?? FeedbackService.instance.send;
    var ok = true;
    try {
      final attached = await _attachments;
      await send(
        type: _type,
        message: _message.text,
        email: _email.text,
        app: attached.app,
        device: attached.device,
        settings: _withSettings ? _settings : null,
      );
    } on FeedbackException {
      ok = false;
    }
    if (!mounted) return;
    setState(() {
      _sending = false;
      _sent = ok;
      if (ok) _message.clear();
    });
  }

  /// Opens the mail app with the message and what the form attaches, for
  /// when the report can't reach the server or the person prefers email.
  /// Without a mail app the address is copied and a snackbar says so.
  Future<void> _emailInstead() async {
    final l = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    final attached = _attached();
    final body = [
      _message.text.trim(),
      if (attached.isNotEmpty) '\n---\n${jsonEncode(attached)}',
    ].join('\n');
    final opened =
        await SupportContact.email(subject: l.feedbackEmailSubject, body: body);
    if (!opened) {
      messenger.showSnackBar(
          SnackBar(content: Text(l.feedbackNoEmailApp(kSupportEmail))));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l.settingsFeedback)),
      body: Form(
        key: _formKey,
        child: ListView(padding: const EdgeInsets.all(16), children: [
          SegmentedButton<FeedbackType>(
            segments: [
              ButtonSegment(
                value: FeedbackType.feedback,
                icon: const Icon(Icons.chat_bubble_outline),
                label: Text(l.feedbackTypeFeedback),
              ),
              ButtonSegment(
                value: FeedbackType.problem,
                icon: const Icon(Icons.bug_report_outlined),
                label: Text(l.feedbackTypeProblem),
              ),
            ],
            selected: {_type},
            onSelectionChanged:
                _sending ? null : (s) => setState(() => _type = s.first),
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _message,
            enabled: !_sending,
            minLines: 5,
            maxLines: 10,
            maxLength: FeedbackService.maxMessage,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(
              labelText: l.feedbackMessage,
              alignLabelWithHint: true,
              border: const OutlineInputBorder(),
            ),
            validator: (v) => (v == null || v.trim().isEmpty)
                ? l.feedbackMessageRequired
                : null,
            onChanged: (_) {
              if (_sent != null) setState(() => _sent = null);
            },
          ),
          const SizedBox(height: 8),
          TextFormField(
            controller: _email,
            enabled: !_sending,
            keyboardType: TextInputType.emailAddress,
            autocorrect: false,
            decoration: InputDecoration(
              labelText: l.feedbackEmail,
              border: const OutlineInputBorder(),
            ),
          ),
          CheckboxListTile(
            value: _withSettings,
            onChanged: _sending ? null : (v) => _toggleSettings(v ?? false),
            controlAffinity: ListTileControlAffinity.leading,
            contentPadding: EdgeInsets.zero,
            title: Text(l.feedbackAttachSettings),
          ),
          const SizedBox(height: 8),
          Text(l.feedbackAttachedPreview, style: theme.textTheme.labelLarge),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(8),
            ),
            child: _loaded == null || (_withSettings && _settings == null)
                ? const Center(
                    child: SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  )
                : SelectableText(
                    const JsonEncoder.withIndent('  ').convert(_attached()),
                    style: theme.textTheme.bodySmall
                        ?.copyWith(fontFamily: 'monospace'),
                  ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: _sending || (_withSettings && _settings == null)
                ? null
                : _submit,
            icon: _sending
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.send),
            label: Text(l.feedbackSend),
          ),
          if (_sent != null) ...[
            const SizedBox(height: 16),
            Text(
              _sent! ? l.feedbackSent : l.feedbackSendError,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: _sent!
                    ? theme.colorScheme.primary
                    : theme.colorScheme.error,
              ),
            ),
            // The server couldn't take it (offline, server down): the same
            // message can still go by email, with nothing typed again.
            if (_sent == false) ...[
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: _emailInstead,
                icon: const Icon(Icons.mail_outline),
                label: Text(l.feedbackSendByEmail),
              ),
            ],
          ],
          const SizedBox(height: 8),
          // Always there: a direct address for people who'd rather email.
          TextButton.icon(
            onPressed: _sending ? null : _emailInstead,
            icon: const Icon(Icons.alternate_email, size: 18),
            label: Text(l.feedbackEmailUs(kSupportEmail),
                textAlign: TextAlign.center),
          ),
        ]),
      ),
    );
  }
}
