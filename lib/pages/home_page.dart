import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ecrit/providers/theme_provider.dart';
import 'package:ecrit/providers/todos_provider.dart';
import 'package:ecrit/providers/habits_provider.dart';
import 'package:ecrit/pages/todo_page.dart';
import 'package:ecrit/pages/habits_page.dart';
import 'package:ecrit/pages/notes_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const TodoPage(),
    const NotesPage(),
    const HabitsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isSmallScreen = constraints.maxWidth < 600;
        final isLargeScreen = constraints.maxWidth > 1200;

        return Scaffold(
          // Appbar
          appBar: AppBar(
            title: const Text('Ecrit'),
            actions: [
              IconButton(
                icon: Consumer<ThemeProvider>(
                  builder: (context, themeProvider, child) {
                    return Icon(
                      themeProvider.isDarkMode
                          ? Icons.light_mode
                          : Icons.dark_mode,
                    );
                  },
                ),
                onPressed: () {
                  Provider.of<ThemeProvider>(context, listen: false)
                      .toggleTheme();
                },
              ),
              IconButton(
                icon: const Icon(Icons.notifications),
                onPressed: () {
                  // TODO: Implement notifications
                },
              ),
              if (!isSmallScreen) ...[
                const SizedBox(width: 8),
                TextButton.icon(
                  onPressed: () {
                    // TODO: Implement profile
                  },
                  icon: const Icon(Icons.person),
                  label: const Text('Profile'),
                ),
              ],
            ],
          ),
          body: Row(
            children: [
              if (!isSmallScreen)
                NavigationRail(
                  extended: isLargeScreen,
                  destinations: const [
                    NavigationRailDestination(
                      icon: Icon(Icons.task),
                      label: Text('Tasks'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.note),
                      label: Text('Notes'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.repeat),
                      label: Text('Habits'),
                    ),
                  ],
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: (index) {
                    setState(() {
                      _selectedIndex = index;
                    });
                  },
                ),
              Expanded(
                child: _pages[_selectedIndex],
              ),
            ],
          ),
          bottomNavigationBar: isSmallScreen
              ? Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 1.0),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: NavigationBar(
                      height: 65,
                      selectedIndex: _selectedIndex,
                      onDestinationSelected: (index) {
                        setState(() {
                          _selectedIndex = index;
                        });
                      },
                      destinations: const [
                        NavigationDestination(
                          icon: Icon(Icons.check_box_outlined),
                          selectedIcon: Icon(Icons.check_box),
                          label: 'Tasks',
                        ),
                        NavigationDestination(
                          icon: Icon(Icons.note_outlined),
                          selectedIcon: Icon(Icons.note),
                          label: 'Notes',
                        ),
                        NavigationDestination(
                          icon: Icon(Icons.repeat_outlined),
                          selectedIcon: Icon(Icons.repeat),
                          label: 'Habits',
                        ),
                      ],
                    ),
                  ),
                )
              : null,
        );
      },
    );
  }
}
