// lib/app/config/theme/app_theme.dart
import 'package:flutter/material.dart';

class AppTheme {
  // El color semilla se mantiene igual, Material You lo adaptará
  final Color seedColor = const Color(0xFF7B1FA2);

  ThemeData getLightTheme() => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorSchemeSeed: seedColor,
    appBarTheme: const AppBarTheme(
      centerTitle: true,
      elevation: 0,
    ),
  );

  ThemeData getDarkTheme() => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorSchemeSeed: seedColor,
    appBarTheme: const AppBarTheme(
      centerTitle: true,
      elevation: 0,
    ),
  );
}