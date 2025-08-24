import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/habit.dart';
import '../providers/habits_provider.dart';

class HabitTile extends StatelessWidget {
  final Habit habit;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const HabitTile({
    super.key,
    required this.habit,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final habitsProvider = Provider.of<HabitsProvider>(context);

    // Check if the habit is completed for today
    final isCompletedToday = habit.id != null &&
        habitsProvider.isHabitCompletedOnDate(
          habit.id,
          DateTime.now(),
        );

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isDark ? Colors.white10 : Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap, // Tap the tile to edit
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                // Habit Icon and Name
                Expanded(
                  child: Row(
                    children: [
                      Icon(
                        habit.icon,
                        color: habit.color,
                        size: 24,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          habit.name,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            decoration: isCompletedToday
                                ? TextDecoration.lineThrough
                                : null,
                            decorationThickness: 2,
                            color: isCompletedToday
                                ? Colors.grey.shade500
                                : (isDark ? Colors.white : Colors.black87),
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
                // Checkbox
                if (habit.id != null)
                  GestureDetector(
                    onTap: () {
                      habitsProvider.toggleHabitCompletion(
                          habit.id!, DateTime.now());
                    },
                    child: Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        color:
                            isCompletedToday ? habit.color : Colors.transparent,
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: isCompletedToday
                              ? habit.color
                              : (isDark
                                  ? Colors.grey.shade600
                                  : Colors.grey.shade400),
                          width: 2,
                        ),
                      ),
                      child: isCompletedToday
                          ? const Icon(Icons.check,
                              color: Colors.white, size: 16)
                          : null,
                    ),
                  ),
                // Delete Button (Optional, can be added later with swipe)
                // IconButton(
                //   icon: const Icon(Icons.delete_outline),
                //   onPressed: habit.id != null ? () => onDelete(habit.id!) : null,
                //   color: isDark ? Colors.white70 : Colors.black54,
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
