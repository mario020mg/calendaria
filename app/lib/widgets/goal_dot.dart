import 'package:flutter/material.dart';

import '../models/goal_palette.dart';

/// A small round marker in a goal's color, shown next to a goal or one of
/// its indicators wherever a list names it.
class GoalDot extends StatelessWidget {
  /// The goal's color (ARGB, as Objective.color).
  final int color;
  final double size;

  const GoalDot({super.key, required this.color, this.size = 8});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: goalColorOf(color),
        shape: BoxShape.circle,
      ),
    );
  }
}

/// Shared goal-name box styling: a light wash of the goal's color over
/// [base] (or the theme's card surface) and a border in the goal's color.
Color goalTintOf(BuildContext context, int argb, {Color? base}) {
  final theme = Theme.of(context);
  return Color.alphaBlend(
    goalColorOf(argb).withValues(alpha: 0.14),
    base ?? theme.cardTheme.color ?? theme.colorScheme.surface,
  );
}

/// Border in the goal's color, rounded by [radius].
RoundedRectangleBorder goalBorderShape(int argb, {double radius = 12}) =>
    RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radius),
      side: BorderSide(color: goalColorOf(argb), width: 1.5),
    );

/// A box naming a goal (or one of its indicators) with the goal's tinted
/// background and colored border.
class GoalNameBox extends StatelessWidget {
  final int color;
  final Widget child;
  final Color? base;
  const GoalNameBox({
    super.key,
    required this.color,
    required this.child,
    this.base,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: ShapeDecoration(
        color: goalTintOf(context, color, base: base),
        shape: goalBorderShape(color, radius: 10),
      ),
      child: child,
    );
  }
}
