import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'providers/favorites_provider.dart';
import 'providers/hymn_provider.dart';
import 'providers/settings_provider.dart';
import 'ui/screens/main_shell.dart';

void main() {
  runApp(const DeftereGimmeApp());
}

class DeftereGimmeApp extends StatelessWidget {
  const DeftereGimmeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => HymnProvider()..loadHymns()),
        ChangeNotifierProvider(
          create: (_) => SettingsProvider()..loadSettings(),
        ),
        ChangeNotifierProvider(
          create: (_) => FavoritesProvider()..loadFavorites(),
        ),
      ],
      child: Consumer<SettingsProvider>(
        builder: (context, settings, _) {
          return MaterialApp(
            title: 'Deftere Gimɗi',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.getTheme(settings.themeMode),
            home: const MainShell(),
          );
        },
      ),
    );
  }
}
