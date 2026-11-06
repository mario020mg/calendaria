import 'package:flutter/widgets.dart';

/// Spacing scale for the widgets. Use these instead of literal `EdgeInsets`
/// or `SizedBox` sizes. Every step is a multiple of 4 dp.
class AppSpace {
  AppSpace._();

  /// Between tightly related lines (a title and its subtitle).
  static const double xs = 4;

  /// Between the parts of one row, and between stacked cards.
  static const double sm = 8;

  /// Compact padding inside a tile or a card header.
  static const double md = 12;

  /// Standard card padding and the screen gutter.
  static const double lg = 16;
}

/// Corner radii. There is one card shape: every card uses [card], so cards
/// look the same across the app. Inner tiles use [control], and pill-shaped
/// chips and badges use [pill].
class AppRadius {
  AppRadius._();

  /// Every card, including its ink splash and any tinted border.
  static const double card = 16;

  /// Tiles and boxes inside a card, which are not cards themselves.
  static const double control = 12;

  /// Chips, badges and other pills.
  static const double pill = 20;
}
