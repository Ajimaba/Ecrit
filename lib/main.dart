import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';

import 'package:ecrit/providers/theme_provider.dart';
import 'package:ecrit/providers/habits_provider.dart';
import 'package:ecrit/providers/todo_lists_provider.dart';
import 'package:ecrit/providers/todos_provider.dart';
import 'package:ecrit/providers/notes_provider.dart';
import 'package:ecrit/pages/home_page.dart';
import 'package:ecrit/models/habit.dart';
import 'package:ecrit/models/todo.dart';
import 'package:ecrit/models/todo_list.dart';
import 'package:ecrit/models/note.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive
  final appDocumentDir = await getApplicationDocumentsDirectory();
  await Hive.initFlutter(appDocumentDir.path);

  // Register Hive Adapters
  Hive.registerAdapter(HabitAdapter());
  Hive.registerAdapter(TodoAdapter());
  Hive.registerAdapter(TodoListAdapter());
  Hive.registerAdapter(NoteAdapter());

  // Open Hive Boxes
  await Hive.openBox<Habit>('habits');
  await Hive.openBox<Todo>('todos');
  await Hive.openBox<TodoList>('todoLists');
  await Hive.openBox<Note>('notes');

  final themeProvider = ThemeProvider();
  await themeProvider.init();

  final todosProvider = TodosProvider();
  await todosProvider.initialize();

  final notesProvider = NotesProvider();
  await notesProvider.initialize();

  final habitsProvider = HabitsProvider();
  await habitsProvider.initialize();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: themeProvider),
        ChangeNotifierProvider.value(value: todosProvider),
        ChangeNotifierProvider.value(value: notesProvider),
        ChangeNotifierProvider.value(value: habitsProvider),
        ChangeNotifierProvider(create: (_) => TodoListsProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp(
          title: 'Ecrit',
          theme: themeProvider.theme,
          darkTheme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.deepPurple,
              brightness: Brightness.dark,
            ),
            useMaterial3: true,
          ),
          home: const HomePage(),
          debugShowCheckedModeBanner: false,
        );
      },
    );
  }
}
