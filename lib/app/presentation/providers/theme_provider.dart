// lib/app/presentation/providers/theme_provider.dart
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.dark; // Por defecto, iniciamos en oscuro
  ThemeMode get themeMode => _themeMode;
  static const String _themePreferenceKey = 'theme_mode';

  ThemeProvider() {
    _loadTheme();
  }

  bool get isDarkMode => _themeMode == ThemeMode.dark;

  // Carga la preferencia de tema guardada
  Future<void> _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final themeIndex = prefs.getInt(_themePreferenceKey) ?? 1; // 1 = dark
    _themeMode = ThemeMode.values[themeIndex];
    notifyListeners();
  }

  // Cambia el tema y guarda la nueva preferencia
  Future<void> toggleTheme() async {
    _themeMode = isDarkMode ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    prefs.setInt(_themePreferenceKey, _themeMode.index);
  }
}