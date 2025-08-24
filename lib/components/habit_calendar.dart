import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/habits_provider.dart';

class HabitCalendar extends StatefulWidget {
  const HabitCalendar({super.key});

  @override
  State<HabitCalendar> createState() => _HabitCalendarState();
}

class _HabitCalendarState extends State<HabitCalendar> {
  // We'll display a few weeks around the current date
  // Let's start with a simple view showing days from the previous month,
  // the current month, and the next month to fill a grid.
  final int _weeksToShow =
      6; // Show 6 weeks to cover a full month and surrounding days

  // For now, let's focus on displaying the days. We'll add navigation later.

  // Helper to get the first day of the week for a given date
  DateTime _getFirstDayOfWeek(DateTime date) {
    return date.subtract(Duration(
        days: date.weekday %
            7)); // Monday is 1, Sunday is 7. We want Sunday to be 0 for the grid.
  }

  @override
  Widget build(BuildContext context) {
    final habitsProvider = Provider.of<HabitsProvider>(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final now = DateTime.now();
    final firstDayOfCalendar =
        _getFirstDayOfWeek(DateTime(now.year, now.month, 1));

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? Colors.white10 : Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          // Placeholder for Month and Year header
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6.0),
            child: Text(
              '${_getMonthName(now.month)} ${now.year}',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : Colors.black87,
              ),
            ),
          ),
          // Weekday headers
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children:
                ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'].map((day) {
              return Expanded(
                child: Text(
                  day,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: isDark ? Colors.white70 : Colors.black54,
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 6),
          // Calendar grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              childAspectRatio: 1,
              mainAxisSpacing: 4,
              crossAxisSpacing: 4,
            ),
            itemCount: _weeksToShow * 7, // Total number of cells in the grid
            itemBuilder: (context, index) {
              final date = firstDayOfCalendar.add(Duration(days: index));
              final isCurrentMonth = date.month == now.month;
              final isToday = date.year == now.year &&
                  date.month == now.month &&
                  date.day == now.day;

              // Get habits completed on this date
              final completedHabits = habitsProvider.habits
                  .where((habit) =>
                      habitsProvider.isHabitCompletedOnDate(habit.id, date))
                  .toList();

              return Container(
                decoration: BoxDecoration(
                  // Highlight today or selected date (we'll add selection later)
                  color: isToday
                      ? (isDark
                          ? Colors.white10
                          : Colors.black.withOpacity(0.05))
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Day number
                    Text(
                      '${date.day}',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight:
                            isToday ? FontWeight.bold : FontWeight.normal,
                        color: isCurrentMonth
                            ? (isDark ? Colors.white : Colors.black87)
                            : (isDark
                                ? Colors.white38
                                : Colors
                                    .black38), // Dim out days from other months
                      ),
                    ),
                    const SizedBox(height: 3),
                    // Habit completion indicators (dots)
                    if (completedHabits.isNotEmpty)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: completedHabits
                            .take(3)
                            .map((habit) => Container(
                                  width: 5,
                                  height: 5,
                                  margin: const EdgeInsets.symmetric(
                                      horizontal: 0.5),
                                  decoration: BoxDecoration(
                                    color: habit
                                        .color, // Use habit color for the dot
                                    shape: BoxShape.circle,
                                  ),
                                ))
                            .toList(),
                      ),
                    // If more than 3 habits completed, show a + indicator
                    if (completedHabits.length > 3)
                      Padding(
                        // Add padding to avoid overlap with dots
                        padding: const EdgeInsets.only(top: 1.0),
                        child: Text('+${completedHabits.length - 3}',
                            style: TextStyle(
                              fontSize: 7,
                              color: isDark ? Colors.white70 : Colors.black54,
                            )),
                      ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // Helper to get month name
  String _getMonthName(int month) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December'
    ];
    return months[month - 1];
  }
}
