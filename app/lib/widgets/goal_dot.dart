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
