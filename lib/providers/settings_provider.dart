import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/theme/app_theme.dart';

class SettingsProvider extends ChangeNotifier {
  static const String _themeKey = 'reading_theme_mode';
  static const String _fontSizeKey = 'reading_font_size';

  static const double minFontSize = 14.0;
  static const double maxFontSize = 30.0;
  static const double defaultFontSize = 18.0;
  static const double fontStep = 2.0;

  AppThemeMode _themeMode = AppThemeMode.light;
  double _fontSize = defaultFontSize;

  AppThemeMode get themeMode => _themeMode;
  double get fontSize => _fontSize;

  bool get canDecreaseFont => _fontSize > minFontSize;
  bool get canIncreaseFont => _fontSize < maxFontSize;

  Future<void> loadSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedThemeIndex = prefs.getInt(_themeKey);
      if (savedThemeIndex != null &&
          savedThemeIndex >= 0 &&
          savedThemeIndex < AppThemeMode.values.length) {
        _themeMode = AppThemeMode.values[savedThemeIndex];
      }

      final savedFontSize = prefs.getDouble(_fontSizeKey);
      if (savedFontSize != null &&
          savedFontSize >= minFontSize &&
          savedFontSize <= maxFontSize) {
        _fontSize = savedFontSize;
      }

      notifyListeners();
    } catch (_) {
      // Conservation des valeurs par défaut si le stockage n'est pas disponible
    }
  }

  Future<void> setThemeMode(AppThemeMode mode) async {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(_themeKey, mode.index);
    } catch (_) {}
  }

  Future<void> increaseFontSize() async {
    if (!canIncreaseFont) return;
    await setFontSize(_fontSize + fontStep);
  }

  Future<void> decreaseFontSize() async {
    if (!canDecreaseFont) return;
    await setFontSize(_fontSize - fontStep);
  }

  Future<void> resetFontSize() async {
    await setFontSize(defaultFontSize);
  }

  Future<void> setFontSize(double value) async {
    final clamped = value.clamp(minFontSize, maxFontSize);
    if (_fontSize == clamped) return;
    _fontSize = clamped;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setDouble(_fontSizeKey, clamped);
    } catch (_) {}
  }
}
