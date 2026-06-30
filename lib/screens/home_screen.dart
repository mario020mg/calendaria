import 'package:flutter/material.dart';
import '../services/ai_service.dart';
import 'today_screen.dart';
import 'objective_screen.dart';
import 'events_screen.dart';
import 'templates_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _idx = 0;

  // Single instance shared across all screens that need it.
  final _aiService = AiService();

  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      const TodayScreen(),
      ObjectivesScreen(aiService: _aiService),
      const EventsScreen(),
      const TemplatesScreen(),
      const SettingsScreen(),
    ];
  }

  static const _destinations = [
    (icon: Icons.today_outlined, activeIcon: Icons.today, label: 'Hoy'),
    (
      icon: Icons.trending_up_outlined,
      activeIcon: Icons.trending_up,
      label: 'Objetivos'
    ),
    (icon: Icons.event_outlined, activeIcon: Icons.event, label: 'Eventos'),
    (
      icon: Icons.view_week_outlined,
      activeIcon: Icons.view_week,
      label: 'Semana'
    ),
    (
      icon: Icons.settings_outlined,
      activeIcon: Icons.settings,
      label: 'Ajustes'
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _idx,
        children: _screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _idx,
        onDestinationSelected: (i) => setState(() => _idx = i),
        destinations: [
          for (final d in _destinations)
            NavigationDestination(
              icon: Icon(d.icon),
              selectedIcon: Icon(d.activeIcon),
              label: d.label,
            ),
        ],
      ),
    );
  }
}
