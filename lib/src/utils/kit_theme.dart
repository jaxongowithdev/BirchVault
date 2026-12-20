// PineBin - Grove theme
import 'package:flutter/material.dart';

class KitTheme {
  static const Color pine = Color(0xFF1B4332);
  static const Color bark = Color(0xFF8B5E3C);
  static const Color cream = Color(0xFFF3EDE2);
  static const Color paper = Color(0xFFF8F4EC);
  static const Color ink = Color(0xFF1C1915);
  static const Color line = Color(0xFFD9CBB8);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: paper,
      fontFamily: 'Georgia',
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: pine,
        onPrimary: cream,
        secondary: bark,
        onSecondary: cream,
        error: Color(0xFF9B2226),
        onError: Colors.white,
        surface: cream,
        onSurface: ink,
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: pine,
        foregroundColor: cream,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          fontFamily: 'Georgia',
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: cream,
        ),
        iconTheme: IconThemeData(color: cream),
      ),
      cardTheme: CardThemeData(
        color: cream,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
          side: BorderSide(color: line),
        ),
      ),
      dividerTheme: const DividerThemeData(color: line, space: 1),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: bark,
        foregroundColor: cream,
        elevation: 0,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: pine,
          foregroundColor: cream,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: cream,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: line),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: line),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: cream,
        indicatorColor: pine,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontFamily: 'Georgia',
            fontSize: 12,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? pine : const Color(0xFF6F6558),
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(color: selected ? cream : pine);
        }),
      ),
    );
  }

  static ThemeData get darkTheme {
    const night = Color(0xFF10261C);
    const card = Color(0xFF1B4332);
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: night,
      fontFamily: 'Georgia',
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: Color(0xFF95D5B2),
        onPrimary: Color(0xFF10261C),
        secondary: Color(0xFFD4A373),
        onSecondary: Color(0xFF10261C),
        error: Color(0xFFFFB4AB),
        onError: Color(0xFF690005),
        surface: card,
        onSurface: Color(0xFFF3EDE2),
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        backgroundColor: night,
        foregroundColor: Color(0xFFF3EDE2),
        titleTextStyle: TextStyle(
          fontFamily: 'Georgia',
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: Color(0xFFF3EDE2),
        ),
      ),
    );
  }
}
