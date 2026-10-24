import 'package:flutter/material.dart';

/// Counts numbers up from 0: [builder] gets a factor running from 0 to 1
/// over [duration] (ease-out), to multiply each shown number by. Shows the
/// final numbers at once when the system asks to reduce motion.
class CountUp extends StatelessWidget {
  final Widget Function(BuildContext context, double t) builder;
  final Duration duration;

  const CountUp({
    super.key,
    required this.builder,
    this.duration = const Duration(milliseconds: 900),
  });

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: reduceMotion ? Duration.zero : duration,
      curve: Curves.easeOutCubic,
      builder: (context, t, _) => builder(context, t),
    );
  }
}
