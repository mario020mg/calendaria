import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../services/feedback_service.dart';

/// Sends a report to the server through [FeedbackService].
typedef SendFeedback = Future<int?> Function({
  required FeedbackType type,
  required String message,
  String? email,
});

/// "Send feedback / Report a problem", reached from Settings: a type choice,
/// a required message (empty or whitespace-only is refused), an optional
/// reply email and a send button. While sending the button shows a spinner;
/// then a success or error message appears under it.
class FeedbackScreen extends StatefulWidget {
  const FeedbackScreen({super.key, this.send});

  /// Sends the report; tests can pass their own. Defaults to
  /// [FeedbackService.instance].
  final SendFeedback? send;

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

  @override
  void dispose() {
    _message.dispose();
    _email.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_sending || !_formKey.currentState!.validate()) return;
    setState(() {
      _sending = true;
      _sent = null;
    });
    final send = widget.send ?? FeedbackService.instance.send;
    var ok = true;
    try {
      await send(type: _type, message: _message.text, email: _email.text);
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
            onSelectionChanged: _sending
                ? null
                : (s) => setState(() => _type = s.first),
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
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: _sending ? null : _submit,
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
          ],
        ]),
      ),
    );
  }
}
