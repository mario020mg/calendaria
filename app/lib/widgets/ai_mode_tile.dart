import 'package:flutter/material.dart';
import '../l10n/l10n.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';

/// One of the three AI choices ([AiMode]) as a selectable card: its name
/// and what it means. Shared by the introduction's AI page and Settings → AI.
class AiModeTile extends StatelessWidget {
  final AiMode mode;
  final bool selected;
  final VoidCallback onTap;

  /// Shows a "Recomendada" badge next to the name.
  final bool recommended;
  const AiModeTile(
      {super.key,
      required this.mode,
      required this.selected,
      required this.onTap,
      this.recommended = false});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final (icon, title, text) = switch (mode) {
      AiMode.duastella => (
          Icons.auto_awesome,
          l.aiModeDuaStella,
          l.aiModeDuaStellaText
        ),
      AiMode.ownKey => (Icons.key, l.aiModeOwnKey, l.aiModeOwnKeyText),
      AiMode.none => (Icons.schedule, l.aiModeLater, l.aiModeLaterText),
    };
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
            color: selected ? AppColors.violet : AppColors.outline,
            width: selected ? 2 : 1),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(icon, color: AppColors.violet),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(title,
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold)),
                      if (recommended)
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppColors.teal.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(l.aiRecommended,
                              style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.teal)),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(text,
                      style: const TextStyle(color: AppColors.onSurface)),
                ],
              ),
            ),
            Icon(
                selected
                    ? Icons.radio_button_checked
                    : Icons.radio_button_unchecked,
                color: selected ? AppColors.violet : AppColors.onSurface),
          ]),
        ),
      ),
    );
  }
}
