import 'package:flutter/material.dart';

class AppTheme {
  // 🌞 LIGHT MODE THEME
  static final ThemeData lightMode = ThemeData(
    brightness: Brightness.light,
    colorScheme: const ColorScheme.light(
      primary: Color.fromARGB(255, 179, 210, 238), // Deep blue
      onPrimary: Color.fromARGB(200, 0, 0, 0),    // Text/icons on primary
      secondary: Color.fromARGB(255, 122, 128, 161), // Indigo accent
      onSecondary: Color.fromARGB(255, 49, 45, 45),     // Text/icons on secondary
      tertiary: Color.fromARGB(255, 138, 195, 203),   // Teal accent
      onTertiary: Color.fromARGB(255, 14, 11, 11),      // Text/icons on tertiary
      surface: Color(0xFFF9FAFB),    // Background of cards, sheets
      onSurface: Color.fromARGB(255, 0, 0, 0),  // Text color
      error: Color(0xFFD32F2F),
      onError: Colors.white,
    ),
    scaffoldBackgroundColor: const Color(0xFFF5F7FA),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF1E88E5),
      foregroundColor: Colors.white,
    ),
  );

  // 🌚 DARK MODE THEME
  static final ThemeData darkMode = ThemeData(
    brightness: Brightness.dark,
    colorScheme: const ColorScheme.dark(
      primary: Color.fromARGB(183, 28, 52, 85), // Muted deep blue
      onPrimary: Colors.white,                   // Text/icons on primary
      secondary: Color.fromARGB(196, 28, 31, 46), // Soft indigo
      onSecondary: Color.fromARGB(202, 200, 200, 200),                   // Text/icons on secondary
      tertiary: Color.fromARGB(190, 0, 58, 63),    // Deep teal accent
      onTertiary: Color.fromARGB(255, 219, 217, 255),                     // Text/icons on tertiary
      surface: Color(0xFF1E1E1E),                  // Card/sheet background
      onSurface: Color(0xFFE0E0E0),
      error: Color(0xFFCF6679),
      onError: Colors.white,
    ),
    scaffoldBackgroundColor: const Color.fromARGB(255, 0, 0, 0),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color.fromARGB(255, 38, 38, 38),
      foregroundColor: Colors.white,
    ),
  );
}
