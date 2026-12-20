// OakPress - Cider press theme
import 'package:flutter/material.dart';

class KitTheme {
  static const Color oak = Color(0xFF3D2914);
  static const Color cider = Color(0xFFC4A35A);
  static const Color cream = Color(0xFFF6EFE2);
  static const Color paper = Color(0xFFFBF6EC);
  static const Color ink = Color(0xFF24180E);
  static const Color line = Color(0xFFD8C7A4);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: paper,
      fontFamily: 'Palatino',
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: oak,
        onPrimary: cream,
        secondary: cider,
        onSecondary: oak,
        error: Color(0xFF9B2226),
        onError: Colors.white,
        surface: cream,
        onSurface: ink,
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: oak,
        foregroundColor: cream,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          fontFamily: 'Palatino',
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: cream,
        ),
        iconTheme: IconThemeData(color: cider),
      ),
      cardTheme: CardThemeData(
        color: cream,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(4)),
          side: BorderSide(color: line),
        ),
      ),
      dividerTheme: const DividerThemeData(color: line, space: 1),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: cider,
        foregroundColor: oak,
        elevation: 0,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: oak,
          foregroundColor: cream,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: cream,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: line),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: line),
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    const night = Color(0xFF1A120A);
    const card = Color(0xFF3D2914);
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: night,
      fontFamily: 'Palatino',
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: Color(0xFFC4A35A),
        onPrimary: Color(0xFF1A120A),
        secondary: Color(0xFFE6D3A3),
        onSecondary: Color(0xFF1A120A),
        error: Color(0xFFFFB4AB),
        onError: Color(0xFF690005),
        surface: card,
        onSurface: Color(0xFFF6EFE2),
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        elevation: 0,
        backgroundColor: night,
        foregroundColor: Color(0xFFF6EFE2),
        titleTextStyle: TextStyle(
          fontFamily: 'Palatino',
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: Color(0xFFF6EFE2),
        ),
      ),
    );
  }
}
