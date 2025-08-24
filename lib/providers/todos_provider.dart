import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/todo.dart';

class TodosProvider with ChangeNotifier {
  late Box<Todo> _todoBox;
  List<Todo> _todos = [];

  List<Todo> get todos => _todos;

  Future<void> initialize() async {
    _todoBox = await Hive.openBox<Todo>('todos');
    _loadTodos();
  }

  void _loadTodos() {
    _todos = _todoBox.values.toList();
    notifyListeners();
  }

  Future<void> addTodo(Todo todo) async {
    await _todoBox.put(todo.id, todo);
    _loadTodos();
  }

  Future<void> updateTodo(Todo todo) async {
    final index = _todos.indexWhere((t) => t.id == todo.id);
    if (index != -1) {
      _todos[index] = todo;
      await _todoBox.put(todo.id, todo);
      notifyListeners();
    }
  }

  Future<void> deleteTodo(String id) async {
    await _todoBox.delete(id);
    _loadTodos();
  }

  Future<void> toggleTodoCompletion(String id) async {
    final index = _todos.indexWhere((todo) => todo.id == id);
    if (index != -1) {
      final todo = _todos[index];
      final updatedTodo = todo.copyWith(
        isCompleted: !todo.isCompleted,
        updatedAt: DateTime.now(),
      );
      _todos[index] = updatedTodo;
      await _todoBox.put(id, updatedTodo);
      notifyListeners();
    }
  }

  List<Map<String, dynamic>> toJson() {
    return _todos.map((todo) => todo.toJson()).toList();
  }

  Future<void> loadFromJson(List<Map<String, dynamic>> json) async {
    await _todoBox.clear();
    _todos.clear();
    _todos.addAll(json.map((data) => Todo.fromJson(data)));
    for (var todo in _todos) {
      await _todoBox.put(todo.id, todo);
    }
    notifyListeners();
  }
}
