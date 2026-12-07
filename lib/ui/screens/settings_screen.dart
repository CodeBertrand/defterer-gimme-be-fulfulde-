import '../widgets/about_developer_section.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../providers/settings_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Paramètres')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Apparence',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          SegmentedButton<AppThemeMode>(
            segments: const [
              ButtonSegment(
                value: AppThemeMode.light,
                icon: Icon(Icons.light_mode_outlined),
                label: Text('Clair'),
              ),
              ButtonSegment(
                value: AppThemeMode.sepia,
                icon: Icon(Icons.auto_stories_outlined),
                label: Text('Sépia'),
              ),
              ButtonSegment(
                value: AppThemeMode.dark,
                icon: Icon(Icons.dark_mode_outlined),
                label: Text('Sombre'),
              ),
            ],
            selected: {settings.themeMode},
            onSelectionChanged: (selection) {
              settings.setThemeMode(selection.first);
            },
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Taille de police (${settings.fontSize.toInt()} pt)',
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              if (settings.fontSize != SettingsProvider.defaultFontSize)
                TextButton(
                  onPressed: settings.resetFontSize,
                  child: const Text('Réinitialiser'),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              IconButton.outlined(
                tooltip: 'Réduire le texte',
                onPressed: settings.canDecreaseFont
                    ? settings.decreaseFontSize
                    : null,
                icon: const Text(
                  'A-',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              Expanded(
                child: Slider(
                  value: settings.fontSize,
                  min: SettingsProvider.minFontSize,
                  max: SettingsProvider.maxFontSize,
                  divisions:
                      ((SettingsProvider.maxFontSize -
                                  SettingsProvider.minFontSize) ~/
                              SettingsProvider.fontStep)
                          .toInt(),
                  label: '${settings.fontSize.toInt()} pt',
                  onChanged: settings.setFontSize,
                ),
              ),
              IconButton.outlined(
                tooltip: 'Agrandir le texte',
                onPressed: settings.canIncreaseFont
                    ? settings.increaseFontSize
                    : null,
                icon: const Text(
                  'A+',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: colorScheme.outlineVariant),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Aperçu de lecture',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Ceniiɗo, Ceniiɗo, Ceniiɗo, Allah baawɗo fuu!\nSubaka law min ngetta ma, min mawnina innde ma.',
                  style: TextStyle(fontSize: settings.fontSize, height: 1.6),
                ),
              ],
            ),
          ),
          const Divider(height: 40),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.menu_book),
            title: const Text('Deftere Gimɗi'),
            subtitle: const Text(
              'Cantiques Adventistes en Fulfuldé — Mode 100 % hors-ligne',
            ),
            trailing: Text(
              'v1.0.0',
              style: TextStyle(color: colorScheme.onSurfaceVariant),
            ),
          ),

          const SizedBox(height: 28),
          const AboutDeveloperSection(),
        ],
      ),
    );
  }
}
