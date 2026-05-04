import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: const Color(0xFFF7F9FC),
      primaryColor: const Color(0xFF111111),
      colorScheme: const ColorScheme.light(
        primary: Color(0xFF111111),
        secondary: Color(0xFF6B7280),
        surface: Colors.white,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFFF7F9FC),
        elevation: 0,
        iconTheme: IconThemeData(color: Color(0xFF111111)),
        titleTextStyle: TextStyle(
          color: Color(0xFF111111),
          fontSize: 24,
          fontWeight: FontWeight.bold,
          letterSpacing: -0.5,
        ),
      ),
      useMaterial3: true,
    );
  }
}
