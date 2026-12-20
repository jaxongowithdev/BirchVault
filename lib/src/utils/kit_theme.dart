// CedarBin - Binroom theme
import 'package:flutter/material.dart';

class KitTheme {
  static const Color cedar = Color(0xFF6B3A2A);
  static const Color sage = Color(0xFF7A8F62);
  static const Color cream = Color(0xFFF4E8D4);
  static const Color paper = Color(0xFFFBF6EE);
  static const Color ink = Color(0xFF2C211C);
  static const Color line = Color(0xFFD8C4AE);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: paper,
      fontFamily: 'Didot',
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: cedar,
        onPrimary: cream,
        secondary: sage,
        onSecondary: ink,
        error: Color(0xFF9B2226),
        onError: Colors.white,
        surface: cream,
        onSurface: ink,
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: cream,
        foregroundColor: ink,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          fontFamily: 'Didot',
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: ink,
        ),
        iconTheme: IconThemeData(color: cedar),
      ),
      cardTheme: CardThemeData(
        color: cream,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(0)),
          side: BorderSide(color: line),
        ),
      ),
      dividerTheme: const DividerThemeData(color: line, space: 1),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: cedar,
        foregroundColor: cream,
        elevation: 0,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: cedar,
          foregroundColor: cream,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          shape: const RoundedRectangleBorder(),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: cream,
        border: const OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(color: line),
        ),
        enabledBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(color: line),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: cream,
        indicatorColor: sage,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontFamily: 'Didot',
            fontSize: 12,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? cedar : const Color(0xFF7A6A5C),
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(color: selected ? cream : cedar);
        }),
      ),
    );
  }

  static ThemeData get darkTheme {
    const night = Color(0xFF2C211C);
    const card = Color(0xFF3B2C26);
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: night,
      fontFamily: 'Didot',
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: Color(0xFFC4A484),
        onPrimary: Color(0xFF2C211C),
        secondary: Color(0xFF7A8F62),
        onSecondary: Color(0xFFF4E8D4),
        error: Color(0xFFFFB4AB),
        onError: Color(0xFF690005),
        surface: card,
        onSurface: Color(0xFFF4E8D4),
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        elevation: 0,
        backgroundColor: night,
        foregroundColor: Color(0xFFF4E8D4),
        titleTextStyle: TextStyle(
          fontFamily: 'Didot',
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: Color(0xFFF4E8D4),
        ),
      ),
    );
  }
}
