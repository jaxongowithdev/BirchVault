// SaltCrate - Yard theme
import 'package:flutter/material.dart';

class KitTheme {
  static const Color brine = Color(0xFF1F6F6A);
  static const Color salt = Color(0xFFF7F4EE);
  static const Color paper = Color(0xFFFBFAF6);
  static const Color charcoal = Color(0xFF2B2B2B);
  static const Color line = Color(0xFFD7D1C6);
  static const Color wood = Color(0xFFB08968);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: paper,
      fontFamily: 'Futura',
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: brine,
        onPrimary: salt,
        secondary: wood,
        onSecondary: charcoal,
        error: Color(0xFF9B2226),
        onError: Colors.white,
        surface: salt,
        onSurface: charcoal,
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: paper,
        foregroundColor: charcoal,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          fontFamily: 'Futura',
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: charcoal,
        ),
        iconTheme: IconThemeData(color: brine),
      ),
      cardTheme: CardThemeData(
        color: salt,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(4)),
          side: BorderSide(color: line),
        ),
      ),
      dividerTheme: const DividerThemeData(color: line, space: 1),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: brine,
        foregroundColor: salt,
        elevation: 0,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: brine,
          foregroundColor: salt,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          shape: const RoundedRectangleBorder(),
        ),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        filled: true,
        fillColor: salt,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(color: line),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(color: line),
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    const night = Color(0xFF142422);
    const card = Color(0xFF1C3330);
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: night,
      fontFamily: 'Futura',
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: Color(0xFF7FCFC8),
        onPrimary: Color(0xFF142422),
        secondary: Color(0xFFB08968),
        onSecondary: Color(0xFFF7F4EE),
        error: Color(0xFFFFB4AB),
        onError: Color(0xFF690005),
        surface: card,
        onSurface: Color(0xFFF7F4EE),
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        elevation: 0,
        backgroundColor: night,
        foregroundColor: Color(0xFFF7F4EE),
        titleTextStyle: TextStyle(
          fontFamily: 'Futura',
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: Color(0xFFF7F4EE),
        ),
      ),
    );
  }
}
