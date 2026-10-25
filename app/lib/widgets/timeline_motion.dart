import 'dart:math' as math;

import 'package:flutter/material.dart';

/// How long a Today timeline tile takes to slide to its new place when the
/// plan changes under it (a block moved later, an adjust, an added block).
const Duration kTimelineMoveDuration = Duration(milliseconds: 450);

/// Fades [child] in while it slides up into place, once, when it is first
/// built with [play] on. [order] staggers tiles (40 ms apart, capped so the
/// whole entrance stays under ~0.7 s). Shows [child] at once when [play] is
/// off or the system asks to reduce motion.
class TimelineEntrance extends StatefulWidget {
  final Widget child;
  final bool play;
  final int order;

  const TimelineEntrance({
    super.key,
    required this.child,
    required this.play,
    this.order = 0,
  });

  @override
  State<TimelineEntrance> createState() => _TimelineEntranceState();
}

class _TimelineEntranceState extends State<TimelineEntrance>
    with SingleTickerProviderStateMixin {
  static const _slide = Duration(milliseconds: 350);
  static const _step = Duration(milliseconds: 40);
  static const _maxStagger = 8;
  static const _rise = 16.0;

  late final AnimationController _ctrl;
  late final Animation<double> _t;
  bool _started = false;

  @override
  void initState() {
    super.initState();
    final delay = _step * math.min(widget.order, _maxStagger);
    final total = delay + _slide;
    _ctrl = AnimationController(vsync: this, duration: total);
    _t = CurvedAnimation(
      parent: _ctrl,
      curve: Interval(delay.inMicroseconds / total.inMicroseconds, 1,
          curve: Curves.easeOutCubic),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // MediaQuery can't be read in initState; decide on the first call only.
    if (_started) return;
    _started = true;
    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    if (widget.play && !reduceMotion) {
      _ctrl.forward();
    } else {
      _ctrl.value = 1;
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _t,
      child: AnimatedBuilder(
        animation: _t,
        child: widget.child,
        builder: (context, child) => Transform.translate(
          offset: Offset(0, (1 - _t.value) * _rise),
          child: child,
        ),
      ),
    );
  }
}
