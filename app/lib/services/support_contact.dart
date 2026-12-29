import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

/// The address people can write to about the app. Mail to the domain is
/// forwarded by the registrar (Namecheap email forwarding), so this alias
/// must have a forward to the developer's inbox.
const kSupportEmail = 'support@duastella.com';

/// Direct email to the developer: the fallback when the in-app report
/// (`FeedbackService`) can't reach the server, and the "Email us" link.
class SupportContact {
  /// Opens the mail app with [kSupportEmail], [subject] and [body] filled
  /// in. Returns false when no mail app could be opened; the address is
  /// then copied to the clipboard so the caller can say so.
  static Future<bool> email({required String subject, String body = ''}) async {
    final uri = mailtoUri(subject: subject, body: body);
    try {
      if (await launchUrl(uri)) return true;
    } on PlatformException {
      // No mail app: fall through to copying the address.
    }
    await Clipboard.setData(const ClipboardData(text: kSupportEmail));
    return false;
  }

  /// `mailto:` link to [kSupportEmail]. Encoded by hand: `Uri`'s query
  /// encoding turns spaces into `+`, which mail apps show as-is.
  static Uri mailtoUri({required String subject, String body = ''}) {
    final query = [
      'subject=${Uri.encodeComponent(subject)}',
      if (body.isNotEmpty) 'body=${Uri.encodeComponent(body)}',
    ].join('&');
    return Uri.parse('mailto:$kSupportEmail?$query');
  }
}
