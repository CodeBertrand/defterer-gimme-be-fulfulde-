import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wakelock_plus/wakelock_plus.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/hymn_model.dart';
import '../../providers/favorites_provider.dart';
import '../../providers/settings_provider.dart';

class ReaderScreen extends StatefulWidget {
  final List<Hymn> hymns;
  final int initialIndex;

  const ReaderScreen({
    super.key,
    required this.hymns,
    required this.initialIndex,
  });

  @override
  State<ReaderScreen> createState() => _ReaderScreenState();
}

class _ReaderScreenState extends State<ReaderScreen> {
  late final PageController _pageController;
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _pageController = PageController(initialPage: widget.initialIndex);
    _setWakelock(true);
  }

  @override
  void dispose() {
    _setWakelock(false);
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _setWakelock(bool enable) async {
    try {
      if (enable) {
        await WakelockPlus.enable();
      } else {
        await WakelockPlus.disable();
      }
    } catch (_) {
      // Ignoré en environnement de test sans canal natif iOS/Android
    }
  }

  void _openAppearanceSheet() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => const _ReaderAppearanceSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentHymn = widget.hymns[_currentIndex];
    final colorScheme = Theme.of(context).colorScheme;
    final fontSize = context.watch<SettingsProvider>().fontSize;
    final favorites = context.watch<FavoritesProvider>();
    final isFav = favorites.isFavorite(currentHymn);

    return Scaffold(
      appBar: AppBar(
        leadingWidth: 116,
        leading: TextButton.icon(
          onPressed: () => Navigator.of(context).pop(),
          icon: Icon(
            Icons.chevron_left,
            size: 22,
            color: colorScheme.onSurfaceVariant,
          ),
          label: Text(
            'Cantiques',
            style: AppTheme.serifStyle(
              fontSize: 15,
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Apparence et taille du texte',
            onPressed: _openAppearanceSheet,
            icon: const Icon(Icons.text_fields, size: 21),
          ),
          IconButton(
            tooltip: isFav ? 'Retirer des favoris' : 'Ajouter aux favoris',
            onPressed: () => favorites.toggleFavorite(currentHymn),
            icon: Icon(
              isFav ? Icons.favorite : Icons.favorite_border,
              size: 21,
              color: isFav ? const Color(0xFFB83B3B) : null,
            ),
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: PageView.builder(
        controller: _pageController,
        itemCount: widget.hymns.length,
        onPageChanged: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        itemBuilder: (context, index) {
          final hymn = widget.hymns[index];
          return _buildHymnContent(hymn, colorScheme, fontSize);
        },
      ),
    );
  }

  Widget _buildHymnContent(
    Hymn hymn,
    ColorScheme colorScheme,
    double fontSize,
  ) {
    final subtitleParts = <String>[
      hymn.category,
      if (hymn.frenchEquivalent != null) 'H&L #${hymn.frenchEquivalent}',
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 56),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            hymn.number,
            textAlign: TextAlign.center,
            style: AppTheme.serifStyle(
              fontSize: 44,
              fontWeight: FontWeight.w700,
              color: colorScheme.secondary,
              height: 1.0,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            hymn.title,
            textAlign: TextAlign.center,
            style: AppTheme.serifStyle(
              fontSize: 25,
              fontWeight: FontWeight.w700,
              color: colorScheme.onSurface,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            subtitleParts.join(' · '),
            textAlign: TextAlign.center,
            style: AppTheme.serifStyle(
              fontSize: 14,
              fontStyle: FontStyle.italic,
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 34),
          for (final stanza in hymn.stanzas) ...[
            Text(
              stanza.text,
              textAlign: TextAlign.center,
              style: AppTheme.serifStyle(
                fontSize: fontSize,
                color: colorScheme.onSurface,
                height: 1.75,
              ),
            ),
            const SizedBox(height: 28),
            if (stanza.number == 1 && hymn.chorus != null) ...[
              Text(
                hymn.chorus!,
                textAlign: TextAlign.center,
                style: AppTheme.serifStyle(
                  fontSize: fontSize,
                  fontStyle: FontStyle.italic,
                  color: colorScheme.onSurface,
                  height: 1.75,
                ),
              ),
              const SizedBox(height: 28),
            ],
          ],
        ],
      ),
    );
  }
}

class _ReaderAppearanceSheet extends StatelessWidget {
  const _ReaderAppearanceSheet();

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    final colorScheme = Theme.of(context).colorScheme;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: colorScheme.outlineVariant,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            Text(
              'Taille du texte',
              style: AppTheme.serifStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: settings.canDecreaseFont
                        ? settings.decreaseFontSize
                        : null,
                    child: const Text(
                      'A-',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    '${settings.fontSize.toInt()} pt',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Expanded(
                  child: OutlinedButton(
                    onPressed: settings.canIncreaseFont
                        ? settings.increaseFontSize
                        : null,
                    child: const Text(
                      'A+',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              'Thème de lecture',
              style: AppTheme.serifStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: SegmentedButton<AppThemeMode>(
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
            ),
          ],
        ),
      ),
    );
  }
}
