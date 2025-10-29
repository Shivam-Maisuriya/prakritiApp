import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';

class StorageService {
  static const String _userKey = 'prakruti_user';
  static const String _themeKey = 'prakruti_dark_mode';
  static const String _trackerKey = 'prakruti_tracker';

  Future<void> saveUser(UserModel user) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString(_userKey, jsonEncode(user.toMap()));
  }

  Future<UserModel?> loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    final s = prefs.getString(_userKey);
    if (s == null) return null;
    return UserModel.fromMap(jsonDecode(s));
  }

  Future<void> clearUser() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.remove(_userKey);
  }

  Future<void> setDarkMode(bool v) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool(_themeKey, v);
  }

  Future<bool> getDarkMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_themeKey) ?? false;
  }

  Future<void> saveTracker(Map<String, bool> tracker) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString(_trackerKey, jsonEncode(tracker));
  }

  Future<Map<String, bool>> loadTracker() async {
    final prefs = await SharedPreferences.getInstance();
    final s = prefs.getString(_trackerKey);
    if (s == null) return {'water': false, 'exercise': false, 'sleep': false};
    final m = Map<String, dynamic>.from(jsonDecode(s));
    return m.map((k, v) => MapEntry(k, v as bool));
  }
}
