import 'package:flutter/material.dart';
import 'placeholder_screen.dart';
import 'todo_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const _green = Color(0xFF66BB6A);

  int _index = 2;

  static const List<String> _quotes = [
    'Do it for ego.',
    "it's you vs you.",
    'academic comeback era.',
    'Lockin lockin',
    'Yes you can!',
  ];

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
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E1E),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                _quotes[_index],
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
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
        backgroundColor: const Color(0xFF1E1E1E),
        indicatorColor: const Color(0x3366BB6A),
        selectedIndex: _index,
        onDestinationSelected: (value) {
          setState(() {
            _index = value;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.calendar_month_rounded),
            selectedIcon:
                Icon(Icons.calendar_month_rounded, color: _green),
            label: 'Calendar',
          ),
          NavigationDestination(
            icon: Icon(Icons.trending_up_rounded),
            selectedIcon: Icon(Icons.trending_up_rounded, color: _green),
            label: 'Progress',
          ),
          NavigationDestination(
            icon: Icon(Icons.check_circle_outline_rounded),
            selectedIcon:
                Icon(Icons.check_circle_rounded, color: _green),
            label: 'To-do',
          ),
          NavigationDestination(
            icon: Icon(Icons.edit_note_rounded),
            selectedIcon: Icon(Icons.edit_note_rounded, color: _green),
            label: 'Notes',
          ),
          NavigationDestination(
            icon: Icon(Icons.description_outlined),
            selectedIcon: Icon(Icons.description_rounded, color: _green),
            label: 'PYQs',
          ),
        ],
      ),
    );
  }
}