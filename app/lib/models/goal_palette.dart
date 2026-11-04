import 'dart:ui' show Color;

/// The colors a goal can have (ARGB ints), picked to stay distinct from each
/// other on the dark theme.
const List<int> kGoalPalette = [
  0xFF7C6FF7, // violet
  0xFF2EC4B6, // teal
  0xFFFFC857, // amber
  0xFFFF6B6B, // coral
  0xFF4ADE80, // green
  0xFF38BDF8, // sky
  0xFFF472B6, // pink
  0xFFFB923C, // orange
  0xFFA3E635, // lime
  0xFF818CF8, // indigo
  0xFF22D3EE, // cyan
  0xFFE879F9, // magenta
];

/// A palette color for a new goal: the first one not in [used], or, when all
/// are taken, the least used one (the earliest on ties).
int nextGoalColor(Iterable<int> used) {
  final counts = {for (final c in kGoalPalette) c: 0};
  for (final u in used) {
    if (counts.containsKey(u)) counts[u] = counts[u]! + 1;
  }
  var best = kGoalPalette.first;
  for (final c in kGoalPalette) {
    if (counts[c]! < counts[best]!) best = c;
  }
  return best;
}

/// [argb] as a [Color].
Color goalColorOf(int argb) => Color(argb);
