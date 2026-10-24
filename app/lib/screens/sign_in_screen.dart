import 'package:flutter/material.dart';
import '../l10n/l10n.dart';
import '../services/auth_service.dart';
import '../theme/app_theme.dart';
import '../widgets/fit_page.dart';

/// Optional sign-in. By email and password ("Sign in", or "Create account"
/// the first time), "Continue with Google" (only when the build has a Google
/// client ID), or by email in two steps (the server emails a 6-digit code,
/// then the user types it). Pops `true` once signed in. Opened from Settings,
/// the introduction's last page, and the Premium screen before buying.
class SignInScreen extends StatefulWidget {
  final AuthService? auth;
  const SignInScreen({super.key, this.auth});
  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  static final _emailPattern = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');

  final _emailCtrl = TextEditingController();
  final _codeCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  late final AuthService _auth;
  bool _codeSent = false;
  bool _showPassword = false;
  bool _busy = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _auth = widget.auth ?? AuthService.instance;
  }

  @override
  void dispose() {
    _emailCtrl.dispose();
    _codeCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  String _messageFor(AuthError error) {
    final l = context.l10n;
    return switch (error) {
      AuthError.invalidEmail => l.signInErrorEmail,
      AuthError.invalidCode => l.signInErrorCode,
      AuthError.tooSoon => l.signInErrorTooSoon,
      AuthError.tooMany => l.signInErrorTooMany,
      AuthError.unavailable => l.signInErrorUnavailable,
      AuthError.network || AuthError.server => l.signInErrorNetwork,
      AuthError.canceled => '',
      AuthError.wrongPassword => l.signInErrorPassword,
      AuthError.passwordTooShort => l.signInErrorPasswordLength,
      AuthError.accountExists => l.signInErrorExists,
    };
  }

  Future<void> _password({required bool create}) async {
    final l = context.l10n;
    final email = _emailCtrl.text.trim();
    final password = _passwordCtrl.text;
    if (!_emailPattern.hasMatch(email)) {
      setState(() => _error = l.signInErrorEmail);
      return;
    }
    if (password.isEmpty ||
        (create && password.length < AuthService.minPassword)) {
      setState(() => _error =
          create ? l.signInErrorPasswordLength : l.signInErrorPassword);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final account =
          await _auth.signInWithPassword(email, password, create: create);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('✅ ${context.l10n.accountSignedInAs(account.email)}'),
      ));
      Navigator.of(context).pop(true);
    } on AuthException catch (e) {
      debugPrint('SignInScreen._password failed: $e');
      if (mounted) setState(() => _error = _messageFor(e.error));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _google() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final account = await _auth.signInWithGoogle();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('✅ ${context.l10n.accountSignedInAs(account.email)}'),
      ));
      Navigator.of(context).pop(true);
    } on AuthException catch (e) {
      debugPrint('SignInScreen._google failed: $e');
      final message = _messageFor(e.error);
      if (mounted) setState(() => _error = message.isEmpty ? null : message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _sendCode() async {
    final email = _emailCtrl.text.trim();
    if (!_emailPattern.hasMatch(email)) {
      setState(() => _error = context.l10n.signInErrorEmail);
      return;
    }
    final language = Localizations.localeOf(context).languageCode;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await _auth.requestCode(email, language: language);
      if (mounted) {
        setState(() {
          _codeSent = true;
          _codeCtrl.clear();
        });
      }
    } on AuthException catch (e) {
      debugPrint('SignInScreen._sendCode failed: $e');
      if (mounted) setState(() => _error = _messageFor(e.error));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _verify() async {
    final code = _codeCtrl.text.replaceAll(RegExp(r'\s'), '');
    if (!RegExp(r'^\d{6}$').hasMatch(code)) {
      setState(() => _error = context.l10n.signInErrorCode);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final account = await _auth.verify(_emailCtrl.text, code);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('✅ ${context.l10n.accountSignedInAs(account.email)}'),
      ));
      Navigator.of(context).pop(true);
    } on AuthException catch (e) {
      debugPrint('SignInScreen._verify failed: $e');
      if (mounted) setState(() => _error = _messageFor(e.error));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l.signInTitle)),
      body: FitPage(
        padding: const EdgeInsets.all(24),
        child:
            Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          if (!_codeSent) ...[
            Text(l.signInAccountIntro,
                textAlign: TextAlign.center,
                style:
                    const TextStyle(color: AppColors.onSurface, fontSize: 15)),
            const SizedBox(height: 24),
            if (AuthService.googleServerClientId.isNotEmpty) ...[
              OutlinedButton.icon(
                onPressed: _busy ? null : _google,
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(52),
                  foregroundColor: AppColors.onBg,
                  side: const BorderSide(color: AppColors.outline),
                ),
                icon: const Text('G',
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.violet)),
                label: Text(l.signInWithGoogle),
              ),
              const SizedBox(height: 20),
              Row(children: [
                const Expanded(child: Divider()),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(l.signInOr,
                      style: const TextStyle(color: AppColors.onSurface)),
                ),
                const Expanded(child: Divider()),
              ]),
              const SizedBox(height: 20),
            ],
            Text(l.signInWithEmail,
                style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(l.signInIntro,
                style:
                    const TextStyle(color: AppColors.onSurface, fontSize: 13)),
            const SizedBox(height: 12),
          ] else ...[
            const Icon(Icons.mark_email_read_outlined,
                size: 48, color: AppColors.violet),
            const SizedBox(height: 16),
            Text(l.signInCodeSent(_emailCtrl.text.trim()),
                textAlign: TextAlign.center,
                style:
                    const TextStyle(color: AppColors.onSurface, fontSize: 15)),
            const SizedBox(height: 24),
          ],
          if (!_codeSent) ...[
            TextField(
              controller: _emailCtrl,
              enabled: !_busy,
              keyboardType: TextInputType.emailAddress,
              autofillHints: const [AutofillHints.email],
              autocorrect: false,
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(labelText: l.signInEmail),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _passwordCtrl,
              enabled: !_busy,
              obscureText: !_showPassword,
              autofillHints: const [AutofillHints.password],
              autocorrect: false,
              enableSuggestions: false,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _password(create: false),
              decoration: InputDecoration(
                labelText: l.signInPassword,
                suffixIcon: IconButton(
                  icon: Icon(_showPassword
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined),
                  onPressed: () =>
                      setState(() => _showPassword = !_showPassword),
                ),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _busy ? null : () => _password(create: false),
              child: Text(_busy ? l.processing : l.accountSignIn),
            ),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: _busy ? null : () => _password(create: true),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.onBg,
                side: const BorderSide(color: AppColors.outline),
              ),
              child: Text(l.signInCreateAccount),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: _busy ? null : _sendCode,
              child: Text(l.signInUseCode),
            ),
          ] else ...[
            TextField(
              controller: _codeCtrl,
              enabled: !_busy,
              keyboardType: TextInputType.number,
              autofillHints: const [AutofillHints.oneTimeCode],
              maxLength: 6,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 24, letterSpacing: 8),
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _verify(),
              decoration:
                  InputDecoration(labelText: l.signInCode, counterText: ''),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _busy ? null : _verify,
              child: Text(_busy ? l.processing : l.accountSignIn),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: _busy ? null : _sendCode,
              child: Text(l.signInResend),
            ),
            TextButton(
              onPressed: _busy
                  ? null
                  : () => setState(() {
                        _codeSent = false;
                        _error = null;
                      }),
              child: Text(l.signInChangeEmail),
            ),
          ],
          if (_error != null) ...[
            const SizedBox(height: 12),
            Text(_error!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: AppColors.error)),
          ],
        ]),
      ),
    );
  }
}
