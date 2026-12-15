import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'placeholder_screen.dart';
import 'settings_screen.dart';
import 'todo_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 2;

  static const List<String> _quotes = [
    'Do it for ego.',
    "it's you vs you.",
    'academic comeback era.',
    'Lockin lockin',
    'Yes you can!',
  ];

  void _openSettings() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const SettingsScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      const PlaceholderScreen(
        title: 'Calendar',
        icon: Icons.calendar_month_rounded,
      ),
      const PlaceholderScreen(
        title: 'Progress',
        icon: Icons.trending_up_rounded,
      ),
      const TodoScreen(),
      const PlaceholderScreen(
        title: 'Notes',
        icon: Icons.edit_note_rounded,
      ),
      const PlaceholderScreen(
        title: 'PYQs',
        icon: Icons.description_outlined,
      ),
    ];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              margin: const EdgeInsets.fromLTRB(16, 12, 16, 12),
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const SizedBox(width: 48),
                  Expanded(
                    child: Text(
                      _quotes[_index],
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: _openSettings,
                    icon: const Icon(Icons.settings_outlined),
                    color: AppColors.accentSoft,
                  ),
                ],
              ),
            ),
            Expanded(
              child: IndexedStack(
                index: _index,
                children: pages,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: AppColors.card,
        indicatorColor: const Color(0x33D3A79E),
        selectedIndex: _index,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            color: selected ? AppColors.accent : AppColors.iconMuted,
          );
        }),
        onDestinationSelected: (value) {
          setState(() {
            _index = value;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(
              Icons.calendar_month_rounded,
              color: AppColors.iconMuted,
            ),
            selectedIcon: Icon(
              Icons.calendar_month_rounded,
              color: AppColors.accent,
            ),
            label: 'Calendar',
          ),
          NavigationDestination(
            icon: Icon(
              Icons.trending_up_rounded,
              color: AppColors.iconMuted,
            ),
            selectedIcon: Icon(
              Icons.trending_up_rounded,
              color: AppColors.accent,
            ),
            label: 'Progress',
          ),
          NavigationDestination(
            icon: Icon(
              Icons.check_circle_outline_rounded,
              color: AppColors.iconMuted,
            ),
            selectedIcon: Icon(
              Icons.check_circle_rounded,
              color: AppColors.accent,
            ),
            label: 'To-do',
          ),
          NavigationDestination(
            icon: Icon(
              Icons.edit_note_rounded,
              color: AppColors.iconMuted,
            ),
            selectedIcon: Icon(
              Icons.edit_note_rounded,
              color: AppColors.accent,
            ),
            label: 'Notes',
          ),
          NavigationDestination(
            icon: Icon(
              Icons.description_outlined,
              color: AppColors.iconMuted,
            ),
            selectedIcon: Icon(
              Icons.description_rounded,
              color: AppColors.accent,
            ),
            label: 'PYQs',
          ),
        ],
      ),
    );
  }
}