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
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: ActivationLevel.values.map((l) {
        final isSelected = l == selected;
        final minH = (usableMinutes * l.min) ~/ 60;
        final maxH = ((usableMinutes * l.max) / 60).round();
        final minPct = (l.min * 100).round();
        final maxPct = (l.max * 100).round();

        return FilterChip(
          label: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(l.localized(context.l10n),
                  style: TextStyle(
                    color: isSelected ? Colors.white : const Color(0xFF9090A8),
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  )),
              Text(
                '$minPct–$maxPct% · ${minH}h–${maxH}h',
                style: TextStyle(
                  color: isSelected
                      ? Colors.white.withAlpha(180)
                      : const Color(0xFF5A5A72),
                  fontSize: 10,
                ),
              ),
            ],
          ),
          selected: isSelected,
          onSelected: (_) => onChanged(l),
          selectedColor: const Color(0xFF7C6AF7),
          checkmarkColor: Colors.white,
          side: BorderSide(
              color: isSelected
                  ? const Color(0xFF7C6AF7)
                  : const Color(0xFF2E2E3E)),
          backgroundColor: const Color(0xFF24242F),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        );
      }).toList(),
    );
  }
}
