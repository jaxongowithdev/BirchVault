// GrainLoft - Loft theme
import 'package:flutter/material.dart';

class KitTheme {
  static const Color navy = Color(0xFF0B1F3A);
  static const Color wheat = Color(0xFFD4A017);
  static const Color cream = Color(0xFFF6E7C1);
  static const Color paper = Color(0xFFFBF6EA);
  static const Color ink = Color(0xFF1A140C);
  static const Color line = Color(0xFFE2D2A8);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: paper,
      fontFamily: 'Baskerville',
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: navy,
        onPrimary: cream,
        secondary: wheat,
        onSecondary: ink,
        error: Color(0xFF9B2226),
        onError: Colors.white,
        surface: cream,
        onSurface: ink,
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: navy,
        foregroundColor: cream,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          fontFamily: 'Baskerville',
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: cream,
        ),
        iconTheme: IconThemeData(color: wheat),
      ),
      cardTheme: CardThemeData(
        color: cream,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(18)),
          side: BorderSide(color: line),
        ),
      ),
      dividerTheme: const DividerThemeData(color: line, space: 1),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: wheat,
        foregroundColor: navy,
        elevation: 0,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: wheat,
          foregroundColor: navy,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: cream,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: line),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: line),
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    const night = Color(0xFF071526);
    const card = Color(0xFF12263F);
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: night,
      fontFamily: 'Baskerville',
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: Color(0xFFD4A017),
        onPrimary: Color(0xFF0B1F3A),
        secondary: Color(0xFFF6E7C1),
        onSecondary: Color(0xFF0B1F3A),
        error: Color(0xFFFFB4AB),
        onError: Color(0xFF690005),
        surface: card,
        onSurface: Color(0xFFF6E7C1),
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        backgroundColor: night,
        foregroundColor: Color(0xFFF6E7C1),
        titleTextStyle: TextStyle(
          fontFamily: 'Baskerville',
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: Color(0xFFF6E7C1),
        ),
      ),
    );
  }
}
