import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/todo_item.dart';

class StorageService {
  static const _nameKey = 'user_name';
  static const _classKey = 'user_class';
  static const _subjectsKey = 'user_subjects';
  static const _todosKey = 'user_todos';

  static Future<void> saveUser({
    required String name,
    required String classInfo,
    required List<String> subjects,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_nameKey, name);
    await prefs.setString(_classKey, classInfo);
    await prefs.setStringList(_subjectsKey, subjects);
  }

  static Future<void> clearUser() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_nameKey);
    await prefs.remove(_classKey);
    await prefs.remove(_subjectsKey);
  }

  static Future<bool> isOnboarded() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey(_nameKey);
  }

  static Future<String> getName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_nameKey) ?? '';
  }

  static Future<String> getClassInfo() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_classKey) ?? '';
  }

  static Future<List<String>> getSubjects() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_subjectsKey) ?? [];
  }

  static Future<void> saveTodos(List<TodoItem> todos) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = todos.map((todo) => jsonEncode(todo.toJson())).toList();
    await prefs.setStringList(_todosKey, encoded);
  }

  static Future<List<TodoItem>> getTodos() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_todosKey) ?? [];
    return raw
        .map((item) =>
            TodoItem.fromJson(jsonDecode(item) as Map<String, dynamic>))
        .toList();
  }
}