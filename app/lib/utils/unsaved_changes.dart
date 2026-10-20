import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

import '../l10n/l10n.dart';

/// Whether a form's [current] field snapshot differs from the [initial] one
/// taken when the form opened (cycle #45). A snapshot is a flat list of the
/// form's saved values (field text, dates as day-only strings, list items),
/// so comparing two of them is a plain element-wise equality check.
bool hasUnsavedChanges(List<Object?> initial, List<Object?> current) =>
    !listEquals(initial, current);

/// Asks "¿Descartar cambios?" and returns `true` only if the user taps
/// "Descartar". The same dialog the template, objective and event forms show
/// when leaving with unsaved edits.
Future<bool> confirmDiscardChanges(BuildContext context) async {
  final l = context.l10n;
  final discard = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(l.discardChangesTitle),
      content: Text(l.discardChangesBody),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l.cancel)),
        FilledButton(
          style: compactFilledButton,
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l.discard)),
      ],
    ),
  );
  return discard == true;
}

/// Day-only key for a snapshot, so a date is compared by calendar day.
String snapshotDate(DateTime d) => '${d.year}-${d.month}-${d.day}';
