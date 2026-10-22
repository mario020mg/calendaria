import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../theme/app_theme.dart';

/// The app's three privacy promises, the same ones the website's
/// "Works offline. Syncs privately. Your AI key never leaves your device."
/// section makes: the app runs fully offline, sync is end-to-end encrypted
/// (`SyncCrypto`, `SyncService`), and the user's own AI key stays in
/// `SecureKeyStore`. Shown on [PremiumScreen] and on the introduction's
/// hours page.
class PrivacyClaims extends StatelessWidget {
  const PrivacyClaims({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final claims = [
      (Icons.cloud_off_outlined, l.privacyOfflineTitle, l.privacyOfflineText),
      (Icons.lock_outline, l.privacySyncTitle, l.privacySyncText),
      (Icons.key_outlined, l.privacyKeyTitle, l.privacyKeyText),
    ];
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: AppColors.outline),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l.privacyHeadline,
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            for (final (icon, title, text) in claims)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(icon, color: AppColors.teal, size: 22),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(title,
                              style:
                                  const TextStyle(fontWeight: FontWeight.w600)),
                          const SizedBox(height: 2),
                          Text(text,
                              style: const TextStyle(
                                  fontSize: 13, color: AppColors.onSurface)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
