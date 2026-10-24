import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

/// A page that fits the screen without scrolling: [child] (laid out at its
/// natural height, so a [Column] rather than a [ListView]) is centred when
/// it fits and scaled down to fit when it doesn't, re-wrapped at the wider
/// width the scale leaves so it still fills the screen. Only content that
/// would need less than [minScale] to fit scrolls, and it is never scaled
/// while the keyboard is up (the user is typing; the page just scrolls).
/// Used by the introduction's pages and the sign-in screen.
class FitPage extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final double minScale;
  const FitPage({
    super.key,
    required this.child,
    this.padding = EdgeInsets.zero,
    this.minScale = 0.75,
  });

  @override
  Widget build(BuildContext context) {
    // The raw insets: Scaffold hides the keyboard from its body's MediaQuery.
    final typing = View.of(context).viewInsets.bottom > 0;
    return LayoutBuilder(
      builder: (context, box) => SingleChildScrollView(
        padding: padding,
        child: _ScaleToFit(
          height: math.max(0, box.maxHeight - padding.vertical),
          minScale: typing ? 1 : minScale,
          child: child,
        ),
      ),
    );
  }
}

class _ScaleToFit extends SingleChildRenderObjectWidget {
  final double height;
  final double minScale;
  const _ScaleToFit(
      {required this.height, required this.minScale, required super.child});

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderScaleToFit(height, minScale);

  @override
  void updateRenderObject(
      BuildContext context, _RenderScaleToFit renderObject) {
    renderObject
      ..height = height
      ..minScale = minScale;
  }
}

class _RenderScaleToFit extends RenderProxyBox {
  _RenderScaleToFit(this._height, this._minScale);

  double _height;
  set height(double v) {
    if (v == _height) return;
    _height = v;
    markNeedsLayout();
  }

  double _minScale;
  set minScale(double v) {
    if (v == _minScale) return;
    _minScale = v;
    markNeedsLayout();
  }

  double _scale = 1;
  Offset _offset = Offset.zero;

  double _layoutAt(double width) {
    child!.layout(BoxConstraints.tightFor(width: width), parentUsesSize: true);
    return child!.size.height;
  }

  @override
  void performLayout() {
    final width = constraints.maxWidth;
    if (child == null) {
      size = constraints.constrain(Size(width, _height));
      return;
    }
    var scale = 1.0;
    var natural = _layoutAt(width);
    // Shrinking also widens the text's lines, so fewer of them: a few
    // rounds settle on the largest scale that fits.
    for (var round = 0;
        round < 4 && natural * scale > _height + 0.5 && scale > _minScale;
        round++) {
      scale = math.max(_minScale, scale * _height / (natural * scale));
      natural = _layoutAt(width / scale);
    }
    _scale = scale;
    final shown = natural * scale;
    size = constraints.constrain(Size(width, math.max(shown, _height)));
    // Centred vertically when it fits.
    _offset = Offset(0, math.max(0, (size.height - shown) / 2));
  }

  Matrix4 get _transform => Matrix4.identity()
    ..translateByDouble(_offset.dx, _offset.dy, 0, 1)
    ..scaleByDouble(_scale, _scale, 1, 1);

  @override
  void paint(PaintingContext context, Offset offset) {
    if (child == null) return;
    layer = context.pushTransform(
        needsCompositing, offset, _transform, super.paint,
        oldLayer: layer is TransformLayer ? layer as TransformLayer : null);
  }

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) {
    if (child == null) return false;
    return result.addWithPaintTransform(
      transform: _transform,
      position: position,
      hitTest: (result, position) => child!.hitTest(result, position: position),
    );
  }

  @override
  void applyPaintTransform(RenderBox child, Matrix4 transform) {
    transform.multiply(_transform);
  }
}
