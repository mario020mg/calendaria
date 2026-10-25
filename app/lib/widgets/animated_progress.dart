import 'package:flutter/material.dart';

/// Animates a 0–1 progress [value] from its old value to the new one
/// (~0.6 s, ease-out) whenever it changes; [builder] gets the value to show.
/// The first build shows [value] as is. Jumps straight to the new value when
/// the system asks to reduce motion.
class AnimatedFraction extends StatelessWidget {
  final double value;
  final Widget Function(BuildContext context, double value) builder;
  final Duration duration;

  const AnimatedFraction({
    super.key,
    required this.value,
    required this.builder,
    this.duration = const Duration(milliseconds: 600),
  });

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    return TweenAnimationBuilder<double>(
      // Only `end` matters after the first build: a new end animates from
      // the value currently shown.
      tween: Tween(begin: value, end: value),
      duration: reduceMotion ? Duration.zero : duration,
      curve: Curves.easeOutCubic,
      builder: (context, v, _) => builder(context, v),
    );
  }
}

/// A rounded [LinearProgressIndicator] whose bar slides from the old
/// [value] to the new one (see [AnimatedFraction]).
class AnimatedProgressBar extends StatelessWidget {
  final double value;
  final double minHeight;
  final Color? backgroundColor;
  final Color? color;

  const AnimatedProgressBar({
    super.key,
    required this.value,
    this.minHeight = 6,
    this.backgroundColor,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedFraction(
      value: value,
      builder: (context, v) => ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: LinearProgressIndicator(
          value: v,
          minHeight: minHeight,
          backgroundColor: backgroundColor,
          valueColor: color == null ? null : AlwaysStoppedAnimation(color!),
        ),
      ),
    );
  }
}
