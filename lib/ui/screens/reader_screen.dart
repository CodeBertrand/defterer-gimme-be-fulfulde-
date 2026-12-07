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

  void _goToPage(int index) {
    if (index >= 0 && index < widget.hymns.length) {
      _pageController.animateToPage(
        index,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
      );
    }
  }

  void _openAppearanceSheet() {
    showModalBottomSheet<void>(
      context: context,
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
        title: Text('Cantique ${currentHymn.number}'),
        actions: [
          IconButton(
            tooltip: isFav ? 'Retirer des favoris' : 'Ajouter aux favoris',
            onPressed: () => favorites.toggleFavorite(currentHymn),
            icon: Icon(
              isFav ? Icons.favorite : Icons.favorite_border,
              color: isFav ? colorScheme.primary : null,
            ),
          ),
          IconButton(
            tooltip: 'Apparence et taille du texte',
            onPressed: _openAppearanceSheet,
            icon: const Icon(Icons.text_fields),
          ),
          IconButton(
            tooltip: 'Cantique précédent',
            onPressed: _currentIndex > 0
                ? () => _goToPage(_currentIndex - 1)
                : null,
            icon: const Icon(Icons.chevron_left),
          ),
          IconButton(
            tooltip: 'Cantique suivant',
            onPressed: _currentIndex < widget.hymns.length - 1
                ? () => _goToPage(_currentIndex + 1)
                : null,
            icon: const Icon(Icons.chevron_right),
          ),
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
          return _buildHymnContent(context, hymn, colorScheme, fontSize);
        },
      ),
    );
  }

  Widget _buildHymnContent(
    BuildContext context,
    Hymn hymn,
    ColorScheme colorScheme,
    double fontSize,
  ) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 48),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            hymn.title,
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              Chip(
                label: Text(hymn.category),
                visualDensity: VisualDensity.compact,
              ),
              if (hymn.frenchEquivalent != null)
                Chip(
                  avatar: const Icon(Icons.translate, size: 16),
                  label: Text('H&L Français #${hymn.frenchEquivalent}'),
                  visualDensity: VisualDensity.compact,
                ),
            ],
          ),
          const Divider(height: 32),
          for (final stanza in hymn.stanzas) ...[
            _buildStanza(stanza, colorScheme, fontSize),
            const SizedBox(height: 24),
            if (stanza.number == 1 && hymn.chorus != null) ...[
              _buildChorus(hymn.chorus!, colorScheme, fontSize),
              const SizedBox(height: 24),
            ],
          ],
        ],
      ),
    );
  }

  Widget _buildStanza(Stanza stanza, ColorScheme colorScheme, double fontSize) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 28,
            child: Column(
              children: [
                Container(
                  width: 26,
                  height: 26,
                  alignment: Alignment.center,
                  margin: const EdgeInsets.only(top: 3),
                  decoration: BoxDecoration(
                    color: colorScheme.primary,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '${stanza.number}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Expanded(
                  child: Container(
                    width: 1.5,
                    decoration: BoxDecoration(
                      color: colorScheme.primary.withValues(alpha: 0.35),
                      borderRadius: BorderRadius.circular(1),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              stanza.text,
              style: TextStyle(fontSize: fontSize, height: 1.65),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChorus(String chorus, ColorScheme colorScheme, double fontSize) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: SizedBox(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'REFRAIN',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.5,
                color: colorScheme.primary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              chorus,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: fontSize,
                fontStyle: FontStyle.italic,
                height: 1.65,
              ),
            ),
          ],
        ),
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
              style: Theme.of(
                context,
              ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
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
              style: Theme.of(
                context,
              ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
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
