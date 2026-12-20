// BirchVault - Main App Entry Point
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/app_providers.dart';
import '../utils/kit_theme.dart';
import 'main_navigator.dart';

class UserScreen extends ConsumerWidget {
  const UserScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settingsAsync = ref.watch(settingsProvider);

    return settingsAsync.when(
      data: (settings) {
        ThemeMode themeMode;
        switch (settings.themeMode) {
          case 'light':
            themeMode = ThemeMode.light;
            break;
          case 'dark':
            themeMode = ThemeMode.dark;
            break;
          case 'system':
          default:
            themeMode = ThemeMode.system;
            break;
        }

        return MaterialApp(
          title: 'BirchVault',
          debugShowCheckedModeBanner: false,
          theme: KitTheme.lightTheme,
          darkTheme: KitTheme.darkTheme,
          themeMode: themeMode,
          home: const MainNavigator(),
        );
      },
      loading: () => MaterialApp(
        title: 'BirchVault',
        debugShowCheckedModeBanner: false,
        theme: KitTheme.lightTheme,
        darkTheme: KitTheme.darkTheme,
        home: const Scaffold(
          body: Center(
            child: CircularProgressIndicator(),
          ),
        ),
      ),
      error: (error, stack) => MaterialApp(
        title: 'BirchVault',
        debugShowCheckedModeBanner: false,
        theme: KitTheme.lightTheme,
        home: Scaffold(
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error, size: 64, color: Colors.red),
                const SizedBox(height: 16),
                Text('Error: $error'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
