import 'package:flutter/material.dart';

/// Opens one of the app's modal bottom sheets: scrollable when tall, kept
/// clear of the system bars, with a drag handle. Its content is an
/// [AppSheet], which gives the title and the inset padding for the keyboard.
Future<T?> showAppSheet<T>(
  BuildContext context, {
  required WidgetBuilder builder,
}) =>
    showModalBottomSheet<T>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: builder,
    );

/// The content of an [showAppSheet] sheet: a title in the theme's
/// `titleLarge`, then [children]. It scrolls in a [SingleChildScrollView] and
/// its bottom padding grows with the keyboard (`viewInsetsOf`), so a focused
/// text field stays visible. Primary buttons among [children] use the theme's
/// filled-button style, which fills the width here.
class AppSheet extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const AppSheet({super.key, required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
          20, 0, 20, 20 + MediaQuery.viewInsetsOf(context).bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          ...children,
        ],
      ),
    );
  }
}
