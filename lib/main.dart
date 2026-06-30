import 'package:ai_calendar/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() async {
  await initializeDateFormatting();
  runApp(const AiCalendarApp());
}

class AiCalendarApp extends StatelessWidget {
  const AiCalendarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AI Calendar',
      debugShowCheckedModeBanner: false,
      theme: aiCalendarTheme(),
      home: const HomeScreen(),
    );
  }
}
