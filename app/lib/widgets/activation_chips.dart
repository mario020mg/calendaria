import 'package:ai_calendar/l10n/l10n.dart';
import 'package:ai_calendar/models/models.dart';
import 'package:flutter/material.dart';

class ActivationChips extends StatelessWidget {
  final ActivationLevel selected;
  final ValueChanged<ActivationLevel> onChanged;
  final int usableMinutes; // NEW

  const ActivationChips({
    super.key,
    required this.selected,
    required this.onChanged,
    required this.usableMinutes,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: ActivationLevel.values.map((l) {
        final isSelected = l == selected;
        final minH = (usableMinutes * l.min) ~/ 60;
        final maxH = ((usableMinutes * l.max) / 60).round();
        final minPct = (l.min * 100).round();
        final maxPct = (l.max * 100).round();

        return Semantics(
          selected: isSelected,
          child: FilterChip(
            label: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(l.localized(context.l10n),
                    style: TextStyle(
                      color: isSelected ? cs.onPrimary : cs.onSurfaceVariant,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    )),
                Text(
                  '$minPct–$maxPct% · ${minH}h–${maxH}h',
                  style: TextStyle(
                    color: isSelected
                        ? cs.onPrimary.withAlpha(180)
                        // Full secondary colour: at 10 sp a faded one
                        // was too pale on the light theme's chips.
                        : cs.onSurfaceVariant,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
            selected: isSelected,
            onSelected: (_) => onChanged(l),
            selectedColor: cs.primary,
            checkmarkColor: cs.onPrimary,
            // Selected: 2 dp primary border plus a check icon, so the state
            // does not rest on colour alone. Keyboard focus: 3 dp primary ring.
            side: WidgetStateBorderSide.resolveWith((states) {
              if (states.contains(WidgetState.focused)) {
                return BorderSide(color: cs.primary, width: 3);
              }
              return BorderSide(
                  color: isSelected ? cs.primary : cs.outline,
                  width: isSelected ? 2 : 1);
            }),
            showCheckmark: true,
            backgroundColor: cs.surfaceContainerHighest,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            // Keep the 48 dp tap target even where the theme or platform density
            // would shrink it.
            materialTapTargetSize: MaterialTapTargetSize.padded,
            visualDensity: VisualDensity.standard,
          ),
        );
      }).toList(),
    );
  }
}
