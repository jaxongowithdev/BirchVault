// BirchVault - Birch vault theme
import 'package:flutter/material.dart';

class KitTheme {
  static const Color birch = Color(0xFFE8E4DC);
  static const Color charcoal = Color(0xFF2B2B2B);
  static const Color brass = Color(0xFFB08D57);
  static const Color paper = Color(0xFFF4F1EA);
  static const Color ink = Color(0xFF1F1F1F);
  static const Color line = Color(0xFFD0CBC0);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: paper,
      fontFamily: 'Avenir',
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: charcoal,
        onPrimary: birch,
        secondary: brass,
        onSecondary: charcoal,
        error: Color(0xFF9B2226),
        onError: Colors.white,
        surface: birch,
        onSurface: ink,
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: birch,
        foregroundColor: charcoal,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          fontFamily: 'Avenir',
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: charcoal,
        ),
        iconTheme: IconThemeData(color: charcoal),
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(18)),
          side: BorderSide(color: line),
        ),
      ),
      dividerTheme: const DividerThemeData(color: line, space: 1),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: charcoal,
        foregroundColor: birch,
        elevation: 0,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: charcoal,
          foregroundColor: birch,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: line),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: line),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: birch,
        indicatorColor: charcoal,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontFamily: 'Avenir',
            fontSize: 12,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? charcoal : const Color(0xFF6B675F),
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(color: selected ? birch : charcoal);
        }),
      ),
    );
  }

  static ThemeData get darkTheme {
    const night = Color(0xFF1A1A1A);
    const card = Color(0xFF2B2B2B);
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: night,
      fontFamily: 'Avenir',
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: Color(0xFFE8E4DC),
        onPrimary: Color(0xFF1A1A1A),
        secondary: Color(0xFFB08D57),
        onSecondary: Color(0xFF1A1A1A),
        error: Color(0xFFFFB4AB),
        onError: Color(0xFF690005),
        surface: card,
        onSurface: Color(0xFFE8E4DC),
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        backgroundColor: night,
        foregroundColor: Color(0xFFE8E4DC),
        titleTextStyle: TextStyle(
          fontFamily: 'Avenir',
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: Color(0xFFE8E4DC),
        ),
      ),
    );
  }
}
