import 'package:flutter/material.dart';
import '../l10n/l10n.dart';
import '../models/models.dart';
import '../theme/app_metrics.dart';

/// One of the three AI choices ([AiMode]) as a selectable card: its name
/// and what it means. Shared by the introduction's AI page and Settings → AI.
///
/// The selected state is shown by a 2 dp primary border, a primary tint and a
/// check icon, so it does not depend on colour alone. Keyboard focus adds a
/// 3 dp primary border and a focus overlay.
class AiModeTile extends StatefulWidget {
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
  State<AiModeTile> createState() => _AiModeTileState();
}

class _AiModeTileState extends State<AiModeTile> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final cs = Theme.of(context).colorScheme;
    final selected = widget.selected;
    final (icon, title, text) = switch (widget.mode) {
      AiMode.duastella => (
          Icons.auto_awesome,
          l.aiModeDuaStella,
          l.aiModeDuaStellaText
        ),
      AiMode.ownKey => (Icons.key, l.aiModeOwnKey, l.aiModeOwnKeyText),
      AiMode.none => (Icons.schedule, l.aiModeLater, l.aiModeLaterText),
    };
    final borderWidth = _focused ? 3.0 : (selected ? 2.0 : 1.0);
    final borderColor = (selected || _focused) ? cs.primary : cs.outline;
    return MergeSemantics(
      child: Semantics(
        selected: selected,
        button: true,
        child: Card(
          margin: const EdgeInsets.symmetric(vertical: AppSpace.sm),
          color: selected ? cs.primary.withValues(alpha: 0.12) : null,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.card),
            side: BorderSide(color: borderColor, width: borderWidth),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(AppRadius.card),
            focusColor: cs.primary.withValues(alpha: 0.16),
            onFocusChange: (f) => setState(() => _focused = f),
            onTap: widget.onTap,
            child: Padding(
              padding: const EdgeInsets.all(AppSpace.lg),
              child:
                  Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(icon, color: cs.primary),
                const SizedBox(width: AppSpace.md),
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
                              // Main text colour: the card's default text is
                              // the grey secondary one.
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: cs.onSurface)),
                          if (widget.recommended)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: AppSpace.sm,
                                  vertical: AppSpace.xs),
                              decoration: BoxDecoration(
                                color: cs.secondary.withValues(alpha: 0.15),
                                borderRadius:
                                    BorderRadius.circular(AppRadius.pill),
                              ),
                              child: Text(l.aiRecommended,
                                  style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: cs.secondary)),
                            ),
                        ],
                      ),
                      const SizedBox(height: AppSpace.xs),
                      Text(text, style: TextStyle(color: cs.onSurfaceVariant)),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpace.sm),
                Icon(
                    selected
                        ? Icons.check_circle
                        : Icons.radio_button_unchecked,
                    color: selected ? cs.primary : cs.onSurfaceVariant),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}
