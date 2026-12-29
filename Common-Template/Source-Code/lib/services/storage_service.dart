import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../utilities/constants.dart';

class StorageService {
  SharedPreferences? _prefs;

  Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  Future<SharedPreferences> _ensurePrefs() async {
    _prefs ??= await SharedPreferences.getInstance();
    return _prefs!;
  }

  Future<ThemeMode> loadThemeMode() async {
    final prefs = await _ensurePrefs();
    final value = prefs.getString(AppConstants.prefThemeMode);
    switch (value) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  Future<void> saveThemeMode(ThemeMode mode) async {
    final prefs = await _ensurePrefs();
    final encoded = switch (mode) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
    };
    await prefs.setString(AppConstants.prefThemeMode, encoded);
  }

  Future<Set<String>> loadCompletedTopics() async {
    final prefs = await _ensurePrefs();
    return (prefs.getStringList(AppConstants.prefCompletedTopics) ?? []).toSet();
  }

  Future<void> saveCompletedTopics(Set<String> ids) async {
    final prefs = await _ensurePrefs();
    await prefs.setStringList(AppConstants.prefCompletedTopics, ids.toList());
  }

  Future<Set<String>> loadBookmarkedTopics() async {
    final prefs = await _ensurePrefs();
    return (prefs.getStringList(AppConstants.prefBookmarkedTopics) ?? []).toSet();
  }

  Future<void> saveBookmarkedTopics(Set<String> ids) async {
    final prefs = await _ensurePrefs();
    await prefs.setStringList(AppConstants.prefBookmarkedTopics, ids.toList());
  }

  Future<int> loadBestQuizScore() async {
    final prefs = await _ensurePrefs();
    return prefs.getInt(AppConstants.prefBestQuizScore) ?? 0;
  }

  Future<void> saveBestQuizScore(int score) async {
    final prefs = await _ensurePrefs();
    await prefs.setInt(AppConstants.prefBestQuizScore, score);
  }

  Future<int> loadQuizzesTaken() async {
    final prefs = await _ensurePrefs();
    return prefs.getInt(AppConstants.prefQuizzesTaken) ?? 0;
  }

  Future<void> saveQuizzesTaken(int count) async {
    final prefs = await _ensurePrefs();
    await prefs.setInt(AppConstants.prefQuizzesTaken, count);
  }
}
