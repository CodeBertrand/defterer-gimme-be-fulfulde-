import 'package:flutter/material.dart';

enum AppThemeMode { light, sepia, dark }

class AppTheme {
  const AppTheme._();

  static const Color emeraldPrimary = Color(0xFF0E6B40);
  static const Color emeraldDark = Color(0xFF094B2C);
  static const Color emeraldVibrant = Color(0xFF158A54);

  static ThemeData getTheme(AppThemeMode mode) {
    switch (mode) {
      case AppThemeMode.light:
        const lightBg = Color(0xFFF7F8F7);
        const lightSurface = Color(0xFFFFFFFF);
        const lightInk = Color(0xFF121816);
        const lightMuted = Color(0xFF5A6561);

        final base = ColorScheme.fromSeed(
          seedColor: emeraldPrimary,
          brightness: Brightness.light,
        );

        return ThemeData(
          useMaterial3: true,
          brightness: Brightness.light,
          scaffoldBackgroundColor: lightBg,
          colorScheme: base.copyWith(
            primary: emeraldPrimary,
            onPrimary: Colors.white,
            primaryContainer: emeraldPrimary,
            onPrimaryContainer: Colors.white,
            secondary: emeraldDark,
            onSecondary: Colors.white,
            secondaryContainer: const Color(0xFFE4ECE8),
            onSecondaryContainer: lightInk,
            surface: lightBg,
            onSurface: lightInk,
            onSurfaceVariant: lightMuted,
            surfaceContainerHighest: const Color(0xFFEBEEEC),
            outlineVariant: const Color(0xFFD5DDD9),
          ),
          appBarTheme: const AppBarTheme(
            backgroundColor: lightBg,
            foregroundColor: lightInk,
            elevation: 0,
            scrolledUnderElevation: 0,
            titleTextStyle: TextStyle(
              color: lightInk,
              fontSize: 22,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.3,
            ),
          ),
          floatingActionButtonTheme: const FloatingActionButtonThemeData(
            backgroundColor: emeraldPrimary,
            foregroundColor: Colors.white,
            elevation: 3,
          ),
          navigationBarTheme: NavigationBarThemeData(
            backgroundColor: lightSurface,
            elevation: 0,
            indicatorColor: emeraldPrimary.withValues(alpha: 0.14),
            iconTheme: WidgetStateProperty.resolveWith((states) {
              if (states.contains(WidgetState.selected)) {
                return const IconThemeData(color: emeraldPrimary);
              }
              return const IconThemeData(color: lightMuted);
            }),
            labelTextStyle: WidgetStateProperty.resolveWith((states) {
              if (states.contains(WidgetState.selected)) {
                return const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: emeraldPrimary,
                );
              }
              return const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: lightMuted,
              );
            }),
          ),
        );

      case AppThemeMode.sepia:
        const sepiaBackground = Color(0xFFF6EFE0);
        const sepiaSurface = Color(0xFFEDE2CC);
        const sepiaInk = Color(0xFF2E241B);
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
            primaryContainer: sepiaAccent,
            onPrimaryContainer: Colors.white,
            secondaryContainer: const Color(0xFFE3D4B7),
            onSecondaryContainer: sepiaInk,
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
          floatingActionButtonTheme: const FloatingActionButtonThemeData(
            backgroundColor: sepiaAccent,
            foregroundColor: Colors.white,
          ),
          navigationBarTheme: const NavigationBarThemeData(
            backgroundColor: sepiaSurface,
            indicatorColor: Color(0xFFD9C39E),
          ),
        );

      case AppThemeMode.dark:
        const darkBg = Color(0xFF0D1311);
        const darkSurface = Color(0xFF151E1B);
        const darkInk = Color(0xFFF1F5F3);
        const darkMuted = Color(0xFF94A39D);

        final baseDark = ColorScheme.fromSeed(
          seedColor: emeraldVibrant,
          brightness: Brightness.dark,
        );

        return ThemeData(
          useMaterial3: true,
          brightness: Brightness.dark,
          scaffoldBackgroundColor: darkBg,
          colorScheme: baseDark.copyWith(
            primary: emeraldVibrant,
            onPrimary: Colors.white,
            primaryContainer: emeraldPrimary,
            onPrimaryContainer: Colors.white,
            secondaryContainer: const Color(0xFF1E2B27),
            onSecondaryContainer: darkInk,
            surface: darkBg,
            onSurface: darkInk,
            onSurfaceVariant: darkMuted,
            surfaceContainerHighest: const Color(0xFF1B2622),
            outlineVariant: const Color(0xFF2A3833),
          ),
          appBarTheme: const AppBarTheme(
            backgroundColor: darkBg,
            foregroundColor: darkInk,
            elevation: 0,
            scrolledUnderElevation: 0,
          ),
          floatingActionButtonTheme: const FloatingActionButtonThemeData(
            backgroundColor: emeraldVibrant,
            foregroundColor: Colors.white,
          ),
          navigationBarTheme: NavigationBarThemeData(
            backgroundColor: darkSurface,
            elevation: 0,
            indicatorColor: emeraldVibrant.withValues(alpha: 0.22),
          ),
        );
    }
  }
}
