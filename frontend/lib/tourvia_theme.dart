import 'package:flutter/material.dart';

class TourviaColors {
  static const primary = Color(0xFF6C35DE);
  static const dark = Color(0xFF4520A8);
  static const accent = Color(0xFF9B6BFF);
  static const soft = Color(0xFFF0EAFF);
  static const background = Color(0xFFF8F7FC);
  static const text = Color(0xFF1B1625);
  static const muted = Color(0xFF756D80);
}

ThemeData tourviaTheme() {
  return ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: TourviaColors.background,
    colorScheme: ColorScheme.fromSeed(seedColor: TourviaColors.primary),
    appBarTheme: const AppBarTheme(
      backgroundColor: TourviaColors.background,
      foregroundColor: TourviaColors.text,
      elevation: 0,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide.none,
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size.fromHeight(52),
        backgroundColor: TourviaColors.primary,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    ),
  );
}
