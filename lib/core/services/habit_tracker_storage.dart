import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class HabitTrackerStorage {
  static const String _keyPrefix = 'habit_tracker_';

  static Future<Map<String, bool>> load(String trackerId) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString('$_keyPrefix$trackerId');
    if (raw == null) return {};
    return Map<String, bool>.from(jsonDecode(raw));
  }

  static Future<void> save(
      String trackerId,
      Map<String, bool> data,
      ) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      '$_keyPrefix$trackerId',
      jsonEncode(data),
    );
  }
}
