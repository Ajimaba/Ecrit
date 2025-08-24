import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../components/habit_tile.dart';
import '../providers/habits_provider.dart';
import '../components/habit_editor_sheet.dart' as editor;
import '../models/habit.dart'; // Import the Habit model
import '../components/habit_calendar.dart'; // Import the HabitCalendar
import '../components/collapsible_fab.dart'; // Import the CollapsibleFab

class HabitsPage extends StatelessWidget {
  const HabitsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final habitsProvider = Provider.of<HabitsProvider>(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor:
          isDark ? const Color(0xFF121212) : const Color(0xFFF0F2F5),
      body: CollapsibleFab(
        // Wrap the body content with CollapsibleFab to listen for scroll notifications
        icon: Icons.add,
        label: 'Add Habit',
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
        onPressed: () async {
          // Show editor for adding new habit
          final newHabit = await showModalBottomSheet<Habit?>(
            context: context,
            isScrollControlled: true,
            builder: (context) => editor.HabitEditorSheet(),
          );
          if (newHabit != null) {
            habitsProvider.addHabit(newHabit);
          }
        },
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Habits',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                const SizedBox(height: 24),
                const HabitCalendar(),
                const SizedBox(height: 24),
                Expanded(
                  child: habitsProvider.habits.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.self_improvement,
                                size: 64,
                                color: isDark ? Colors.white38 : Colors.black26,
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'No habits yet',
                                style: TextStyle(
                                  fontSize: 18,
                                  color:
                                      isDark ? Colors.white60 : Colors.black45,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Tap the + button to add a new habit',
                                style: TextStyle(
                                  fontSize: 14,
                                  color:
                                      isDark ? Colors.white38 : Colors.black26,
                                ),
                              ),
                            ],
                          ),
                        )
                      : ListView.builder(
                          itemCount: habitsProvider.habits.length,
                          itemBuilder: (context, index) {
                            final habit = habitsProvider.habits[index];
                            return HabitTile(
                              habit: habit,
                              onTap: () async {
                                // Show editor for editing existing habit
                                final updatedHabit =
                                    await showModalBottomSheet<Habit?>(
                                  context: context,
                                  isScrollControlled: true,
                                  builder: (context) =>
                                      editor.HabitEditorSheet(habit: habit),
                                );
                                if (updatedHabit != null) {
                                  habitsProvider.updateHabit(updatedHabit);
                                }
                              },
                              onDelete: () {
                                // Optional: Add a confirmation dialog before deleting
                                habitsProvider.deleteHabit(habit.id);
                              },
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
      // The floatingActionButton is now handled by the CollapsibleFab widget wrapping the body
      floatingActionButton: null,
    );
  }
}
