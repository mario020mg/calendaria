import 'package:ai_calendar/widgets/fit_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// A page [blocks] × 100 px tall with a button at the bottom.
Widget _page(int blocks, {VoidCallback? onTap}) => MaterialApp(
      home: Scaffold(
        body: FitPage(
          child: Column(children: [
            for (var i = 0; i < blocks; i++) const SizedBox(height: 100),
            ElevatedButton(onPressed: onTap, child: const Text('Go')),
          ]),
        ),
      ),
    );

bool _scrolls(WidgetTester tester) {
  final state = tester.state<ScrollableState>(find.byType(Scrollable).first);
  return state.position.maxScrollExtent > 0;
}

void main() {
  testWidgets('content that fits is not scaled and does not scroll',
      (tester) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(_page(5));
    expect(_scrolls(tester), isFalse);
  });

  testWidgets('a bit too tall: shrinks to fit, no scroll, still tappable',
      (tester) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    var taps = 0;
    await tester.pumpWidget(_page(9, onTap: () => taps++)); // ~950 px
    expect(_scrolls(tester), isFalse);
    final button = tester.getRect(find.byType(ElevatedButton));
    expect(button.bottom, lessThanOrEqualTo(800));
    await tester.tap(find.byType(ElevatedButton));
    expect(taps, 1);
  });

  testWidgets('far too tall: scrolls instead of shrinking past 75%',
      (tester) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(_page(20)); // ~2050 px
    expect(_scrolls(tester), isTrue);
  });
}
