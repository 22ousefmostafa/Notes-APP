import 'package:flutter/material.dart';

class AppTheme {
  static const Color background = Color(0xFF0B1020);
  static const Color surface = Color(0xFF121A2B);
  static const Color primary = Color(0xFF4CC9F0);
  static const Color secondary = Color(0xFFF72585);
  static const Color onSurface = Color(0xFFE6ECFF);

  static ThemeData darkTheme() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: const ColorScheme.dark(
        primary: primary,
        secondary: secondary,
        surface: surface,
        onSurface: onSurface,
      ),
      scaffoldBackgroundColor: background,
      appBarTheme: const AppBarTheme(
        backgroundColor: background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
      ),
      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: Color(0xFF1B243A),
        contentTextStyle: TextStyle(color: Color(0xFFE8EEFF)),
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }

  static const BoxDecoration notesBackgroundDecoration = BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: <Color>[background, surface],
    ),
  );
}
