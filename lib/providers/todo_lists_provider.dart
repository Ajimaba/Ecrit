import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/todo_list.dart';

class TodoListsProvider extends ChangeNotifier {
  late Box<TodoList> _todoListBox;
  late Box<dynamic> _jsonBox;
  List<TodoList> _todoLists = [];

  List<TodoList> get todoLists => _todoLists;

  Future<void> initialize() async {
    _todoListBox = await Hive.openBox<TodoList>('todoLists');
    _jsonBox = await Hive.openBox<dynamic>('todoListsJson');
    await _loadTodoLists();
  }

  Future<void> _loadTodoLists() async {
    _todoLists = _todoListBox.values.toList();
    if (_todoLists.isEmpty) {
      await _createDefaultLists();
    }
    notifyListeners();
  }

  Future<void> _createDefaultLists() async {
    final defaultLists = [
      TodoList(
        title: "Today's Tasks",
        filter: 'today',
      ),
      TodoList(
        title: "Incomplete Tasks",
        filter: 'incomplete',
      ),
    ];

    for (final list in defaultLists) {
      await _todoListBox.put(list.id, list);
    }
    _todoLists = defaultLists;
  }

  Future<void> addTodoList(TodoList todoList) async {
    await _todoListBox.put(todoList.id, todoList);
    _todoLists.add(todoList);
    notifyListeners();
  }

  Future<void> updateTodoList(TodoList todoList) async {
    await _todoListBox.put(todoList.id, todoList);
    final index = _todoLists.indexWhere((list) => list.id == todoList.id);
    if (index != -1) {
      _todoLists[index] = todoList;
      notifyListeners();
    }
  }

  Future<void> deleteTodoList(String id) async {
    await _todoListBox.delete(id);
    _todoLists.removeWhere((list) => list.id == id);
    notifyListeners();
  }

  Future<void> clearAll() async {
    await _todoListBox.clear();
    await _jsonBox.clear();
    _todoLists.clear();
    notifyListeners();
  }

  Future<void> saveToJson() async {
    final json = _todoLists.map((list) => list.toJson()).toList();
    await _jsonBox.put('todo_lists', json);
  }

  Future<void> loadFromJson() async {
    final json = _jsonBox.get('todo_lists') as List<dynamic>?;
    if (json != null) {
      _todoLists = json
          .map((item) => TodoList.fromJson(item as Map<String, dynamic>))
          .toList();
      for (final list in _todoLists) {
        await _todoListBox.put(list.id, list);
      }
      notifyListeners();
    }
  }
}
