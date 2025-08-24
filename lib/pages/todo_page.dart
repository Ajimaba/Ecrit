import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ecrit/models/todo.dart';
import 'package:ecrit/models/todo_list.dart';
import 'package:ecrit/providers/todos_provider.dart';
import 'package:ecrit/providers/todo_lists_provider.dart';
import 'package:ecrit/components/todo_tile.dart';
import 'package:ecrit/components/todo_editor_sheet.dart';
import 'package:ecrit/components/collapsible_fab.dart';
import 'package:visibility_detector/visibility_detector.dart';

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  bool _isInitialized = false;
  final ScrollController _scrollController = ScrollController();
  final Map<int, double> _tileVisibility = {};
  String? _lastCreatedTaskId;

  @override
  void initState() {
    super.initState();
    _initializeProviders();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _initializeProviders() async {
    try {
      await Provider.of<TodosProvider>(context, listen: false).initialize();
      await Provider.of<TodoListsProvider>(context, listen: false).initialize();
      if (mounted) {
        setState(() {
          _isInitialized = true;
        });
      }
    } catch (e) {
      debugPrint('Error initializing providers: $e');
    }
  }

  void _updateTileVisibility(int index, double visibility) {
    setState(() {
      _tileVisibility[index] = visibility;
    });
  }

  int _getMostVisibleTileIndex() {
    if (_tileVisibility.isEmpty) return 0;
    return _tileVisibility.entries
        .reduce((a, b) => a.value > b.value ? a : b)
        .key;
  }

  void _scrollToTask(String taskId) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final todos = context.read<TodosProvider>().todos;
      final taskIndex = todos.indexWhere((todo) => todo.id == taskId);
      if (taskIndex != -1) {
        final tileWidth = 316.0;
        final tileIndex = (taskIndex / 5).floor(); // Assuming ~5 tasks per tile
        final scrollPosition = tileIndex * tileWidth;

        _scrollController.animateTo(
          scrollPosition,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _addNewTile() async {
    final todoList = TodoList(
      title: 'New List',
      filter: 'all',
    );
    await context.read<TodoListsProvider>().addTodoList(todoList);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );

      final newTileIndex =
          context.read<TodoListsProvider>().todoLists.length - 1;
      _updateTileVisibility(newTileIndex, 1.0);
    });
  }

  void _updateTileTitle(int index, String newTitle) async {
    final todoLists = context.read<TodoListsProvider>().todoLists;
    if (index < todoLists.length) {
      final todoList = todoLists[index];
      final updatedList = todoList.copyWith(
        title: newTitle,
        updatedAt: DateTime.now(),
      );
      await context.read<TodoListsProvider>().updateTodoList(updatedList);
    }
  }

  void _showAddTodoDialog() {
    final mostVisibleIndex = _getMostVisibleTileIndex();
    final todoLists = context.read<TodoListsProvider>().todoLists;
    if (mostVisibleIndex < todoLists.length) {
      final tileId = todoLists[mostVisibleIndex].id;
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        builder: (context) => TodoEditorSheet(
          todo: null,
          onSave: (todo) async {
            final updatedTodo = todo.copyWith(
              id: '${todo.id}_$tileId', // Add tile ID to todo ID
            );
            await context.read<TodosProvider>().addTodo(updatedTodo);
            _lastCreatedTaskId = updatedTodo.id;
            _scrollToTask(updatedTodo.id);
          },
        ),
      );
    }
  }

  void _deleteTile(int index) async {
    final todoLists = context.read<TodoListsProvider>().todoLists;
    if (index < todoLists.length) {
      await context
          .read<TodoListsProvider>()
          .deleteTodoList(todoLists[index].id);
    }
  }

  List<Todo> _getFilteredTodos(String filter, String tileId) {
    final todos = context.watch<TodosProvider>().todos;
    final tileTodos =
        todos.where((todo) => todo.id.endsWith('_$tileId')).toList();

    switch (filter) {
      case 'incomplete':
        return tileTodos.where((todo) => !todo.isCompleted).toList();
      case 'all':
      default:
        return tileTodos;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = Theme.of(context).colorScheme.primary;
    final todosProvider = context.watch<TodosProvider>();
    final todoListsProvider = context.watch<TodoListsProvider>();

    if (!_isInitialized) {
      return Scaffold(
        backgroundColor:
            isDark ? const Color(0xFF121212) : const Color(0xFFF0F2F5),
        body: Center(
          child: CircularProgressIndicator(
            color: primaryColor,
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor:
          isDark ? const Color(0xFF121212) : const Color(0xFFF0F2F5),
      body: CollapsibleFab(
        icon: Icons.add,
        label: 'Add Task',
        backgroundColor: primaryColor,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
        onPressed: _showAddTodoDialog,
        child: GestureDetector(
          onDoubleTap: _showAddTodoDialog,
          child: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                  child: Row(
                    children: [
                      Text(
                        'My Tasks',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        '${todosProvider.todos.where((todo) => todo.isCompleted).length}/${todosProvider.todos.length}',
                        style: TextStyle(
                          fontSize: 14,
                          color: isDark ? Colors.white70 : Colors.black54,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: _addNewTile,
                          borderRadius: BorderRadius.circular(8),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: isDark
                                  ? const Color(0xFF2A2A2A)
                                  : const Color(0xFFF5F5F5),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: isDark ? Colors.white24 : Colors.black12,
                                width: 1,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.add,
                                  size: 18,
                                  color:
                                      isDark ? Colors.white70 : Colors.black54,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  'New List',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: isDark
                                        ? Colors.white70
                                        : Colors.black54,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    controller: _scrollController,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.only(left: 16),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: todoListsProvider.todoLists
                                .asMap()
                                .entries
                                .map((entry) {
                              final index = entry.key;
                              final todoList = entry.value;
                              return VisibilityDetector(
                                key: Key('tile_$index'),
                                onVisibilityChanged: (info) {
                                  _updateTileVisibility(
                                      index, info.visibleFraction);
                                },
                                child: TodoTile(
                                  tasks: _getFilteredTodos(
                                    todoList.filter,
                                    todoList.id,
                                  ),
                                  onToggle: (taskIndex) {
                                    final todo = _getFilteredTodos(
                                      todoList.filter,
                                      todoList.id,
                                    )[taskIndex];
                                    todosProvider.toggleTodoCompletion(todo.id);
                                  },
                                  onDelete: (taskIndex) {
                                    final todo = _getFilteredTodos(
                                      todoList.filter,
                                      todoList.id,
                                    )[taskIndex];
                                    todosProvider.deleteTodo(todo.id);
                                  },
                                  onEdit: (taskIndex) {
                                    final todo = _getFilteredTodos(
                                      todoList.filter,
                                      todoList.id,
                                    )[taskIndex];
                                    showModalBottomSheet(
                                      context: context,
                                      isScrollControlled: true,
                                      builder: (context) => TodoEditorSheet(
                                        todo: todo,
                                        onSave: (updatedTodo) async {
                                          await todosProvider
                                              .updateTodo(updatedTodo);
                                        },
                                      ),
                                    );
                                  },
                                  title: todoList.title,
                                  onTitleChange: (newTitle) =>
                                      _updateTileTitle(index, newTitle),
                                  onAddTask: () => _showAddTodoDialog(),
                                  isActive: index == _getMostVisibleTileIndex(),
                                  onDeleteTile: () => _deleteTile(index),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
