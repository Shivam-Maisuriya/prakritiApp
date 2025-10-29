import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/storage_service.dart';

class AppState extends ChangeNotifier {
  final StorageService _storage = StorageService();

  UserModel? user;
  bool darkMode = false;
  Map<String, bool> tracker = {'water': false, 'exercise': false, 'sleep': false};

  AppState() {
    _loadFromStorage();
  }

  Future<void> _loadFromStorage() async {
    user = await _storage.loadUser();
    darkMode = await _storage.getDarkMode();
    tracker = await _storage.loadTracker();
    notifyListeners();
  }

  Future<void> setUser(UserModel u) async {
    user = u;
    await _storage.saveUser(u);
    notifyListeners();
  }

  Future<void> logout() async {
    user = null;
    await _storage.clearUser();
    notifyListeners();
  }

  Future<void> setDarkMode(bool v) async {
    darkMode = v;
    await _storage.setDarkMode(v);
    notifyListeners();
  }

  Future<void> setTracker(String key, bool val) async {
    tracker[key] = val;
    await _storage.saveTracker(tracker);
    notifyListeners();
  }

  void updateScores(int v, int p, int k) async {
    if (user == null) return;
    user!.vataScore = v;
    user!.pittaScore = p;
    user!.kaphaScore = k;

    // determine dominant (tie handling)
    Map<String, int> scores = {'Vata': v, 'Pitta': p, 'Kapha': k};
    final sorted = scores.keys.toList()..sort((a, b) => scores[b]!.compareTo(scores[a]!));
    if (scores[sorted[0]] == scores[sorted[1]]) {
      // dual dosha - combine names with hyphen
      user!.prakriti = '${sorted[0]}-${sorted[1]}';
    } else {
      user!.prakriti = sorted.first;
    }

    await _storage.saveUser(user!);
    notifyListeners();
  }
}
