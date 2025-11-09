// Todo Service - Handles data persistence using SharedPreferences
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/todo_model.dart';

class TodoService {
  static const String _todosKey = 'todos';

  // Load all todos from storage
  Future<List<TodoModel>> loadTodos() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final todosJson = prefs.getStringList(_todosKey) ?? [];
      return todosJson
          .map((json) => TodoModel.fromJson(jsonDecode(json)))
          .toList();
    } catch (e) {
      return [];
    }
  }

  // Save all todos to storage
  Future<bool> saveTodos(List<TodoModel> todos) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final todosJson = todos
          .map((todo) => jsonEncode(todo.toJson()))
          .toList();
      return await prefs.setStringList(_todosKey, todosJson);
    } catch (e) {
      return false;
    }
  }

  // Clear all todos
  Future<bool> clearTodos() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return await prefs.remove(_todosKey);
    } catch (e) {
      return false;
    }
  }
}

