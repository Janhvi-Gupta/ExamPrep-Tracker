import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const _nameKey = 'user_name';
  static const _classKey = 'user_class';
  static const _subjectsKey = 'user_subjects';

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
}