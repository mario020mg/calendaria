import 'dart:math' as math;

import 'package:flutter/material.dart';

/// How long a celebration plays. Kept under ~1 s so it never holds up the
/// next tap.
const Duration kCelebrationDuration = Duration(milliseconds: 900);

/// Plays a short celebration over everything: a check mark drawing itself
/// in a filling ring, plus a burst of stars when [burst] is on (for big
/// moments). Centred on [anchor]'s widget when given, else on the screen.
/// It ignores touches, so it never blocks input, removes itself when done,
/// and does nothing under the system's reduce-motion setting.
void celebrate(BuildContext context,
    {BuildContext? anchor, bool burst = false}) {
  if (MediaQuery.maybeDisableAnimationsOf(context) ?? false) return;
  final overlay = Overlay.maybeOf(context, rootOverlay: true);
  if (overlay == null) return;

  Offset? center;
  final box = anchor?.findRenderObject();
  if (box is RenderBox && box.attached && box.hasSize) {
    final overlayBox = overlay.context.findRenderObject();
    center = box.localToGlobal(box.size.center(Offset.zero),
        ancestor: overlayBox is RenderBox ? overlayBox : null);
  }

  late final OverlayEntry entry;
  entry = OverlayEntry(
    builder: (_) => IgnorePointer(
      child: _CelebrationView(
        center: center,
        burst: burst,
        onDone: () {
          if (entry.mounted) entry.remove();
        },
      ),
    ),
  );
  overlay.insert(entry);
}

class _CelebrationView extends StatefulWidget {
  final Offset? center;
  final bool burst;
  final VoidCallback onDone;

  const _CelebrationView(
      {required this.center, required this.burst, required this.onDone});

  @override
  State<_CelebrationView> createState() => _CelebrationViewState();
}

class _CelebrationViewState extends State<_CelebrationView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl =
      AnimationController(vsync: this, duration: kCelebrationDuration)
        ..addStatusListener((s) {
          if (s == AnimationStatus.completed) widget.onDone();
        })
        ..forward();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;
    return RepaintBoundary(
      child: CustomPaint(
        size: Size.infinite,
        painter: _CelebrationPainter(
          progress: _ctrl,
          center: widget.center,
          burst: widget.burst,
          color: color,
        ),
      ),
    );
  }
}

class _CelebrationPainter extends CustomPainter {
  final Animation<double> progress;
  final Offset? center;
  final bool burst;
  final Color color;

  static const _starColors = [
    Color(0xFFFFD54F),
    Color(0xFFFF8A65),
    Color(0xFF81C784),
    Color(0xFF64B5F6),
    Color(0xFFBA68C8),
  ];

  _CelebrationPainter({
    required this.progress,
    required this.center,
    required this.burst,
    required this.color,
  }) : super(repaint: progress);

  /// [t]'s part between [begin] and [end], as 0–1.
  static double _span(double t, double begin, double end) =>
      ((t - begin) / (end - begin)).clamp(0.0, 1.0);

  @override
  void paint(Canvas canvas, Size size) {
    final t = progress.value;
    final c = center ?? size.center(Offset.zero);
    final radius = burst ? 36.0 : 24.0;
    // Everything fades out over the last fifth.
    final fade = 1 - _span(t, 0.8, 1);

    // Ring that fills around the check mark.
    final ring = Curves.easeOutCubic.transform(_span(t, 0, 0.45));
    canvas.drawCircle(
        c,
        radius * (0.6 + 0.4 * ring),
        Paint()
          ..color = color.withValues(alpha: 0.18 * fade * ring)
          ..style = PaintingStyle.fill);
    canvas.drawArc(
      Rect.fromCircle(center: c, radius: radius),
      -math.pi / 2,
      2 * math.pi * ring,
      false,
      Paint()
        ..color = color.withValues(alpha: fade)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round,
    );

    // The check mark draws itself.
    final draw = Curves.easeOut.transform(_span(t, 0.15, 0.55));
    if (draw > 0) {
      final check = Path()
        ..moveTo(c.dx - radius * 0.42, c.dy + radius * 0.02)
        ..lineTo(c.dx - radius * 0.1, c.dy + radius * 0.34)
        ..lineTo(c.dx + radius * 0.45, c.dy - radius * 0.3);
      final metric = check.computeMetrics().first;
      canvas.drawPath(
        metric.extractPath(0, metric.length * draw),
        Paint()
          ..color = color.withValues(alpha: fade)
          ..style = PaintingStyle.stroke
          ..strokeWidth = burst ? 5 : 4
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
    }

    if (!burst) return;
    // Stars fly out from the ring, spin a little and fade.
    final fly = Curves.easeOutQuart.transform(_span(t, 0.2, 1));
    if (fly <= 0) return;
    const count = 14;
    for (var i = 0; i < count; i++) {
      final angle = 2 * math.pi * i / count + (i.isEven ? 0 : 0.2);
      final reach = radius + (i.isEven ? 90.0 : 64.0) * fly;
      final p = c + Offset(math.cos(angle), math.sin(angle)) * reach;
      final starSize = (i.isEven ? 7.0 : 5.0) * (1 - 0.4 * fly);
      _drawStar(
        canvas,
        p,
        starSize,
        angle + fly * math.pi,
        Paint()
          ..color = _starColors[i % _starColors.length]
              .withValues(alpha: 1 - _span(t, 0.6, 1)),
      );
    }
  }

  static void _drawStar(
      Canvas canvas, Offset c, double r, double rotation, Paint paint) {
    final path = Path();
    for (var k = 0; k < 10; k++) {
      final a = rotation + math.pi * k / 5;
      final len = k.isEven ? r : r * 0.45;
      final p = c + Offset(math.cos(a), math.sin(a)) * len;
      if (k == 0) {
        path.moveTo(p.dx, p.dy);
      } else {
        path.lineTo(p.dx, p.dy);
      }
    }
    canvas.drawPath(path..close(), paint);
  }

  @override
  bool shouldRepaint(_CelebrationPainter old) =>
      old.center != center || old.burst != burst || old.color != color;
}
