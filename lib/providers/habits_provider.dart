import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart'; // Import hive_flutter
import '../models/habit.dart';

class HabitsProvider with ChangeNotifier {
  // Use a late variable for the Hive box
  late Box<Habit> _habitBox;

  // Private list to hold habits loaded from Hive
  List<Habit> _habits = [];

  // Constructor to open the Hive box and load data
  HabitsProvider() {
    initialize();
  }

  // Async method to open the box and load data
  Future<void> initialize() async {
    _habitBox = await Hive.openBox<Habit>('habits'); // Open the box
    // Load habits from the box
    _habits = _habitBox.values.toList();
    notifyListeners(); // Notify listeners after loading data
  }

  // Override dispose to close the box when the provider is disposed
  @override
  void dispose() {
    _habitBox.close();
    super.dispose();
  }

  List<Habit> get habits {
    // Sort habits: first by scheduled time (if any), then by completion status for today
    final today = DateTime.now();
    final sortedHabits = List<Habit>.from(_habits);

    sortedHabits.sort((a, b) {
      // 1. Sort by scheduled time (habits with time first, then by time)
      if (a.scheduledTime != null && b.scheduledTime == null) return -1;
      if (a.scheduledTime == null && b.scheduledTime != null) return 1;
      if (a.scheduledTime != null && b.scheduledTime != null) {
        final timeA = a.scheduledTime!;
        final timeB = b.scheduledTime!;
        final timeComparison = timeA.hour.compareTo(timeB.hour);
        if (timeComparison != 0) return timeComparison;
        return timeA.minute.compareTo(timeB.minute);
      }

      // 2. Sort by completion status for today (incomplete first)
      // Use the provider's method to check completion status
      final isCompletedTodayA = isHabitCompletedOnDate(a.id, today);
      final isCompletedTodayB = isHabitCompletedOnDate(b.id, today);
      if (isCompletedTodayA != isCompletedTodayB) {
        return isCompletedTodayA
            ? 1
            : -1; // Incomplete (-1) comes before completed (1)
      }

      // 3. Secondary sort (e.g., by name) if times and completion status are the same
      return a.name.compareTo(b.name);
    });

    return List.unmodifiable(sortedHabits);
  }

  void addHabit(Habit habit) {
    _habits.add(habit); // Add to the in-memory list
    _habitBox.put(habit.id, habit); // Save to Hive
    notifyListeners();
  }

  void updateHabit(Habit habit) {
    final index = _habits.indexWhere((h) => h.id == habit.id);
    if (index != -1) {
      _habits[index] = habit; // Update in-memory list
      _habitBox.put(habit.id, habit); // Update in Hive
      notifyListeners();
    }
  }

  void deleteHabit(String id) {
    _habits
        .removeWhere((habit) => habit.id == id); // Remove from in-memory list
    _habitBox.delete(id); // Remove from Hive
    notifyListeners();
  }

  bool toggleHabitCompletion(String id, DateTime date) {
    final index = _habits.indexWhere((h) => h.id == id);
    if (index != -1) {
      final habit = _habits[index];
      final completedDates = List<DateTime>.from(habit.completedDates);

      // Normalize the date to avoid time-based comparison issues
      final dateToToggle = DateTime(date.year, date.month, date.day);
      final todayWeekday =
          dateToToggle.weekday % 7; // Sunday is 0, Saturday is 6

      // Check if the habit is scheduled for this day
      if (!habit.scheduledDays.contains(todayWeekday)) {
        // Habit is not scheduled for this day, do not toggle and return false
        return false;
      }

      if (completedDates.any((d) =>
          d.year == dateToToggle.year &&
          d.month == dateToToggle.month &&
          d.day == dateToToggle.day)) {
        // Remove completion date
        completedDates.removeWhere((d) =>
            d.year == dateToToggle.year &&
            d.month == dateToToggle.month &&
            d.day == dateToToggle.day);
      } else {
        // Add completion date
        completedDates.add(dateToToggle);
      }

      // Sort completed dates to easily calculate streak later (optional but good practice)
      completedDates.sort((a, b) => a.compareTo(b));

      _habits[index] = habit.copyWith(
        completedDates: completedDates,
        updatedAt: DateTime.now(),
      );

      _habitBox.put(habit.id, _habits[index]); // Save the updated habit to Hive

      notifyListeners();
      return true; // Successfully toggled
    }
    return false; // Habit not found
  }

  bool isHabitCompletedOnDate(String id, DateTime date) {
    try {
      final habit = _habits.firstWhere((h) => h.id == id);
      // Normalize the date for comparison
      final dateToCheck = DateTime(date.year, date.month, date.day);
      return habit.completedDates.any((d) =>
          d.year == dateToCheck.year &&
          d.month == dateToCheck.month &&
          d.day == dateToCheck.day);
    } catch (e) {
      // Handle case where habit is not found (e.g., deleted)
      return false;
    }
  }

  // Helper to get habits scheduled for a specific date
  List<Habit> getHabitsScheduledForDate(DateTime date) {
    final weekday = date.weekday % 7; // Sunday is 0, Saturday is 6
    return _habits
        .where((habit) => habit.scheduledDays.contains(weekday))
        .toList();
  }
}
