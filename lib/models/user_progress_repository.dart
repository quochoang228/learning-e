import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'user_progress.dart';

class UserProgressRepository {
  static const String _key = 'user_progress';

  static Future<UserProgress> load() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_key);
    if (jsonString == null) return UserProgress.initial();
    return UserProgress.fromJson(json.decode(jsonString));
  }

  static Future<void> save(UserProgress progress) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, json.encode(progress.toJson()));
  }

  static Future<void> reset() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}
