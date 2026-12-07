import 'package:flutter/material.dart';

enum AppThemeMode { light, sepia, dark }

class AppTheme {
  const AppTheme._();

  static const Color _primaryGreen = Color(0xFF1B4D3E);

  static ThemeData getTheme(AppThemeMode mode) {
    switch (mode) {
      case AppThemeMode.light:
        return ThemeData(
          useMaterial3: true,
          brightness: Brightness.light,
          colorScheme: ColorScheme.fromSeed(
            seedColor: _primaryGreen,
            brightness: Brightness.light,
          ),
        );

      case AppThemeMode.sepia:
        const sepiaBackground = Color(0xFFF6EFE0);
        const sepiaSurface = Color(0xFFEDE2CC);
        const sepiaInk = Color(0xFF3B2F23);
        const sepiaAccent = Color(0xFF6E472B);

        final baseScheme = ColorScheme.fromSeed(
          seedColor: sepiaAccent,
          brightness: Brightness.light,
        );

        return ThemeData(
          useMaterial3: true,
          brightness: Brightness.light,
          scaffoldBackgroundColor: sepiaBackground,
          colorScheme: baseScheme.copyWith(
            primary: sepiaAccent,
            onPrimary: Colors.white,
            primaryContainer: const Color(0xFFE2D1B3),
            onPrimaryContainer: sepiaInk,
            surface: sepiaBackground,
            onSurface: sepiaInk,
            onSurfaceVariant: const Color(0xFF5C4B3B),
            surfaceContainerHighest: sepiaSurface,
            outlineVariant: const Color(0xFFD5C4A6),
          ),
          appBarTheme: const AppBarTheme(
            backgroundColor: sepiaBackground,
            foregroundColor: sepiaInk,
            elevation: 0,
            scrolledUnderElevation: 0,
          ),
          navigationBarTheme: const NavigationBarThemeData(
            backgroundColor: sepiaSurface,
            indicatorColor: Color(0xFFD9C39E),
          ),
        );

      case AppThemeMode.dark:
        return ThemeData(
          useMaterial3: true,
          brightness: Brightness.dark,
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF4CAF8B),
            brightness: Brightness.dark,
          ),
        );
    }
  }
}
