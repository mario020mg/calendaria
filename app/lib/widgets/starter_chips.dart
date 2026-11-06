import 'package:flutter/material.dart';

import '../l10n/l10n.dart';

/// A row of tappable starters (`services/starters.dart`) under a "Start
/// from a template" heading.
class StarterChips extends StatelessWidget {
  final List<(String label, VoidCallback onTap)> items;
  const StarterChips({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final cs = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(l.starterTitle,
            style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 2),
        Text(l.starterHint,
            style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final (label, onTap) in items)
              ActionChip(
                label: Text(label),
                onPressed: onTap,
                materialTapTargetSize: MaterialTapTargetSize.padded,
                visualDensity: VisualDensity.standard,
              ),
          ],
        ),
      ],
    );
  }
}
