import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;
  bool _isDegree = false; // Mặc định false nghĩa là dùng Radian

  ThemeMode get themeMode => _themeMode;
  bool get isDegree => _isDegree;

  SettingsProvider() {
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final themeIndex = prefs.getInt('theme_mode') ?? 0;
    _themeMode = ThemeMode.values[themeIndex];
    _isDegree = prefs.getBool('is_degree') ?? false;
    notifyListeners();
  }

  void setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('theme_mode', mode.index);
    notifyListeners();
  }

  void toggleAngleMode(bool isDegree) async {
    _isDegree = isDegree;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_degree', isDegree);
    notifyListeners();
  }
}