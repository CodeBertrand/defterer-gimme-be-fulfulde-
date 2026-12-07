import 'package:flutter/material.dart';
import 'package:wakelock_plus/wakelock_plus.dart';
import '../../data/models/hymn_model.dart';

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

  @override
  Widget build(BuildContext context) {
    final currentHymn = widget.hymns[_currentIndex];
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text('Cantique ${currentHymn.number}'),
        actions: [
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
          return _buildHymnContent(context, hymn, colorScheme);
        },
      ),
    );
  }

  Widget _buildHymnContent(
    BuildContext context,
    Hymn hymn,
    ColorScheme colorScheme,
  ) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            hymn.title,
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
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
            _buildStanza(stanza, colorScheme),
            const SizedBox(height: 20),
            if (stanza.number == 1 && hymn.chorus != null) ...[
              _buildChorus(hymn.chorus!, colorScheme),
              const SizedBox(height: 20),
            ],
          ],
        ],
      ),
    );
  }

  Widget _buildStanza(Stanza stanza, ColorScheme colorScheme) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 28,
          height: 28,
          alignment: Alignment.center,
          margin: const EdgeInsets.only(top: 2, right: 12),
          decoration: BoxDecoration(
            color: colorScheme.primaryContainer,
            shape: BoxShape.circle,
          ),
          child: Text(
            '${stanza.number}',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 13,
              color: colorScheme.onPrimaryContainer,
            ),
          ),
        ),
        Expanded(
          child: Text(
            stanza.text,
            style: const TextStyle(fontSize: 18, height: 1.6),
          ),
        ),
      ],
    );
  }

  Widget _buildChorus(String chorus, ColorScheme colorScheme) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(12),
        border: Border(left: BorderSide(color: colorScheme.primary, width: 4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Refrain',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
              color: colorScheme.primary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            chorus,
            style: const TextStyle(
              fontSize: 18,
              fontStyle: FontStyle.italic,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}
