import 'package:flutter/material.dart';

enum AppThemeMode { light, sepia, dark }

class AppTheme {
  const AppTheme._();

  static const String serifFont = 'Georgia';
  static const List<String> serifFallback = ['Times New Roman', 'serif'];

  static const Color paperBackground = Color(0xFFF7F5F0);
  static const Color paperSurface = Color(0xFFFFFFFF);
  static const Color paperBorder = Color(0xFFE4E0D8);
  static const Color inkPrimary = Color(0xFF191A19);
  static const Color inkMuted = Color(0xFF6E716D);
  static const Color slateNumber = Color(0xFF1A5676);

  static TextStyle serifStyle({
    double? fontSize,
    FontWeight? fontWeight,
    FontStyle? fontStyle,
    Color? color,
    double? height,
    double? letterSpacing,
  }) {
    return TextStyle(
      fontFamily: serifFont,
      fontFamilyFallback: serifFallback,
      fontSize: fontSize,
      fontWeight: fontWeight,
      fontStyle: fontStyle,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  static ThemeData getTheme(AppThemeMode mode) {
    switch (mode) {
      case AppThemeMode.light:
        final base = ColorScheme.fromSeed(
          seedColor: slateNumber,
          brightness: Brightness.light,
        );

        return ThemeData(
          useMaterial3: true,
          brightness: Brightness.light,
          scaffoldBackgroundColor: paperBackground,
          dividerColor: paperBorder,
          colorScheme: base.copyWith(
            primary: inkPrimary,
            onPrimary: Colors.white,
            secondary: slateNumber,
            onSecondary: Colors.white,
            primaryContainer: inkPrimary,
            onPrimaryContainer: Colors.white,
            secondaryContainer: const Color(0xFFEBE8E0),
            onSecondaryContainer: inkPrimary,
            surface: paperBackground,
            onSurface: inkPrimary,
            onSurfaceVariant: inkMuted,
            surfaceContainerHighest: paperSurface,
            outlineVariant: paperBorder,
          ),
          appBarTheme: AppBarTheme(
            backgroundColor: paperBackground,
            foregroundColor: inkPrimary,
            elevation: 0,
            scrolledUnderElevation: 0,
            titleTextStyle: serifStyle(
              color: inkPrimary,
              fontSize: 19,
              fontWeight: FontWeight.w700,
            ),
          ),
        );

      case AppThemeMode.sepia:
        const sepiaBg = Color(0xFFF2E9D8);
        const sepiaCard = Color(0xFFFAF4E8);
        const sepiaBorder = Color(0xFFDFD3BC);
        const sepiaInk = Color(0xFF2B2118);
        const sepiaMuted = Color(0xFF6B5B4B);
        const sepiaAccent = Color(0xFF6E472B);

        final base = ColorScheme.fromSeed(
          seedColor: sepiaAccent,
          brightness: Brightness.light,
        );

        return ThemeData(
          useMaterial3: true,
          brightness: Brightness.light,
          scaffoldBackgroundColor: sepiaBg,
          dividerColor: sepiaBorder,
          colorScheme: base.copyWith(
            primary: sepiaInk,
            onPrimary: sepiaCard,
            secondary: sepiaAccent,
            onSecondary: Colors.white,
            primaryContainer: sepiaInk,
            onPrimaryContainer: sepiaCard,
            secondaryContainer: const Color(0xFFE6D9C2),
            onSecondaryContainer: sepiaInk,
            surface: sepiaBg,
            onSurface: sepiaInk,
            onSurfaceVariant: sepiaMuted,
            surfaceContainerHighest: sepiaCard,
            outlineVariant: sepiaBorder,
          ),
          appBarTheme: AppBarTheme(
            backgroundColor: sepiaBg,
            foregroundColor: sepiaInk,
            elevation: 0,
            scrolledUnderElevation: 0,
            titleTextStyle: serifStyle(
              color: sepiaInk,
              fontSize: 19,
              fontWeight: FontWeight.w700,
            ),
          ),
        );

      case AppThemeMode.dark:
        const darkBg = Color(0xFF121312);
        const darkCard = Color(0xFF1B1D1B);
        const darkBorder = Color(0xFF2B2E2B);
        const darkInk = Color(0xFFF2F0EA);
        const darkMuted = Color(0xFF969892);
        const darkBlue = Color(0xFF6BA8C9);

        final base = ColorScheme.fromSeed(
          seedColor: darkBlue,
          brightness: Brightness.dark,
        );

        return ThemeData(
          useMaterial3: true,
          brightness: Brightness.dark,
          scaffoldBackgroundColor: darkBg,
          dividerColor: darkBorder,
          colorScheme: base.copyWith(
            primary: darkInk,
            onPrimary: darkBg,
            secondary: darkBlue,
            onSecondary: darkBg,
            primaryContainer: darkInk,
            onPrimaryContainer: darkBg,
            secondaryContainer: const Color(0xFF242724),
            onSecondaryContainer: darkInk,
            surface: darkBg,
            onSurface: darkInk,
            onSurfaceVariant: darkMuted,
            surfaceContainerHighest: darkCard,
            outlineVariant: darkBorder,
          ),
          appBarTheme: AppBarTheme(
            backgroundColor: darkBg,
            foregroundColor: darkInk,
            elevation: 0,
            scrolledUnderElevation: 0,
            titleTextStyle: serifStyle(
              color: darkInk,
              fontSize: 19,
              fontWeight: FontWeight.w700,
            ),
          ),
        );
    }
  }
}
