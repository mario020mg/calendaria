import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// The wait while the AI builds the first objective (the introduction's
/// demo): a small star that bobs and glows, three dots orbiting it, and
/// [messages] taking turns below, one every few seconds.
class GoalLoading extends StatefulWidget {
  final List<String> messages;
  const GoalLoading({super.key, required this.messages});

  @override
  State<GoalLoading> createState() => _GoalLoadingState();
}

class _GoalLoadingState extends State<GoalLoading>
    with SingleTickerProviderStateMixin {
  // One loop of the orbit; the bob and glow run twice per loop.
  late final AnimationController _loop = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 2400))
    ..repeat();
  // Which message to show: 0, 1, 2… every few seconds.
  final _ticks =
      Stream.periodic(const Duration(milliseconds: 3200), (i) => i + 1);

  @override
  void dispose() {
    _loop.dispose();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Reduce motion: the star rests at a fixed pose (the start of the loop)
    // and the messages change without a fade; the messages still change.
    if (_reduceMotion) {
      _loop
        ..stop()
        ..value = 0;
    } else if (!_loop.isAnimating) {
      _loop.repeat();
    }
  }

  bool get _reduceMotion =>
      MediaQuery.maybeDisableAnimationsOf(context) ?? false;

  @override
  Widget build(BuildContext context) {
    return Column(mainAxisSize: MainAxisSize.min, children: [
      SizedBox(
        width: 140,
        height: 140,
        child: AnimatedBuilder(
          animation: _loop,
          builder: (context, _) {
            final t = _loop.value;
            final wave = math.sin(t * 4 * math.pi); // -1..1, twice a loop
            return Stack(alignment: Alignment.center, children: [
              // Soft glow behind the star.
              Container(
                width: 70 + 10 * wave,
                height: 70 + 10 * wave,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.violet.withValues(alpha: 0.18 + 0.08 * wave),
                ),
              ),
              for (var i = 0; i < 3; i++)
                _dot(t + i / 3,
                    [AppColors.teal, AppColors.amber, AppColors.violet][i]),
              Transform.translate(
                offset: Offset(0, -6 * wave),
                child: Transform.rotate(
                  angle: 0.25 * math.sin(t * 2 * math.pi),
                  child: Transform.scale(
                    scale: 1 + 0.08 * wave,
                    child: const Icon(Icons.auto_awesome,
                        size: 48, color: AppColors.violet),
                  ),
                ),
              ),
            ]);
          },
        ),
      ),
      const SizedBox(height: 12),
      StreamBuilder<int>(
        stream: _ticks,
        initialData: 0,
        builder: (context, snap) {
          final messages = widget.messages;
          if (messages.isEmpty) return const SizedBox.shrink();
          final text = messages[(snap.data ?? 0) % messages.length];
          return AnimatedSwitcher(
            duration: _reduceMotion
                ? Duration.zero
                : const Duration(milliseconds: 400),
            child: Text(text,
                key: ValueKey(text),
                textAlign: TextAlign.center,
                style:
                    const TextStyle(fontSize: 15, color: AppColors.onSurface)),
          );
        },
      ),
    ]);
  }

  /// A dot on a slightly flattened orbit, at [phase] (0..1) of the loop:
  /// smaller and fainter on the far side, as if behind the star.
  Widget _dot(double phase, Color color) {
    final angle = phase * 2 * math.pi;
    final depth = (math.sin(angle) + 1) / 2; // 0 far .. 1 near
    return Transform.translate(
      offset: Offset(52 * math.cos(angle), 22 * math.sin(angle)),
      child: Container(
        width: 7 + 5 * depth,
        height: 7 + 5 * depth,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color.withValues(alpha: 0.45 + 0.55 * depth),
        ),
      ),
    );
  }
}
