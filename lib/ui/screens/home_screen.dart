import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/hymn_model.dart';
import '../../providers/favorites_provider.dart';
import '../../providers/hymn_provider.dart';
import '../../providers/settings_provider.dart';
import '../widgets/fulfulde_keyboard_bar.dart';
import '../widgets/hymn_tile.dart';
import '../widgets/numeric_jump_modal.dart';
import 'reader_screen.dart';
import 'settings_screen.dart';

enum _HomeTab { all, favorites }

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();
  bool _isSearchFocused = false;
  _HomeTab _activeTab = _HomeTab.all;

  @override
  void initState() {
    super.initState();
    _searchFocusNode.addListener(_handleFocusChange);
  }

  @override
  void dispose() {
    _searchFocusNode.removeListener(_handleFocusChange);
    _searchFocusNode.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _handleFocusChange() {
    setState(() {
      _isSearchFocused = _searchFocusNode.hasFocus;
    });
  }

  void _openNumericJumpModal(List<Hymn> allHymns) {
    _searchFocusNode.unfocus();
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => NumericJumpModal(hymns: allHymns),
    );
  }

  void _toggleQuickTheme(SettingsProvider settings) {
    final nextMode = settings.themeMode == AppThemeMode.dark
        ? AppThemeMode.light
        : AppThemeMode.dark;
    settings.setThemeMode(nextMode);
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HymnProvider>();
    final favorites = context.watch<FavoritesProvider>();
    final settings = context.watch<SettingsProvider>();
    final colorScheme = Theme.of(context).colorScheme;

    final baseList = provider.filteredHymns;
    final displayedHymns = _activeTab == _HomeTab.favorites
        ? baseList.where((h) => favorites.isFavorite(h)).toList()
        : baseList;

    final isSearching = provider.searchQuery.isNotEmpty || _isSearchFocused;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Deftere Gimmi'),
        centerTitle: false,
        actions: [
          if (provider.hymns.isNotEmpty)
            IconButton(
              tooltip: 'Accès rapide par numéro',
              onPressed: () => _openNumericJumpModal(provider.hymns),
              icon: const Icon(Icons.dialpad, size: 21),
            ),
          IconButton(
            tooltip: 'Paramètres',
            onPressed: () {
              _searchFocusNode.unfocus();
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (_) => const SettingsScreen()));
            },
            icon: const Icon(Icons.settings_outlined, size: 22),
          ),
          IconButton(
            tooltip: 'Mode clair / sombre',
            onPressed: () => _toggleQuickTheme(settings),
            icon: Icon(
              settings.themeMode == AppThemeMode.dark
                  ? Icons.light_mode_outlined
                  : Icons.dark_mode_outlined,
              size: 21,
            ),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: CustomScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              slivers: [
                SliverToBoxAdapter(child: _buildEditorialHeader(colorScheme)),
                SliverToBoxAdapter(
                  child: _buildSearchAndFilters(
                    context,
                    provider,
                    favorites,
                    colorScheme,
                    isSearching,
                  ),
                ),
                ..._buildSliverHymns(
                  context,
                  provider,
                  favorites,
                  displayedHymns,
                  colorScheme,
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 32)),
              ],
            ),
          ),
          if (_isSearchFocused)
            FulfuldeKeyboardBar(
              controller: _searchController,
              onChanged: provider.setSearchQuery,
            ),
        ],
      ),
    );
  }

  Widget _buildEditorialHeader(ColorScheme colorScheme) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 22),
      child: Column(
        children: [
          Text(
            'CANTIQUE ADVENTISTE · FULFULDE',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.8,
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Deftere Gimmi',
            textAlign: TextAlign.center,
            style: AppTheme.serifStyle(
              fontSize: 34,
              fontWeight: FontWeight.w700,
              color: colorScheme.onSurface,
              height: 1.1,
              letterSpacing: -0.5,
            ),
          ),
          Text(
            'Be Fulfulde',
            textAlign: TextAlign.center,
            style: AppTheme.serifStyle(
              fontSize: 34,
              fontWeight: FontWeight.w700,
              color: colorScheme.onSurfaceVariant,
              height: 1.15,
              letterSpacing: -0.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchAndFilters(
    BuildContext context,
    HymnProvider provider,
    FavoritesProvider favorites,
    ColorScheme colorScheme,
    bool isSearching,
  ) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: colorScheme.outlineVariant),
            ),
            child: TextField(
              controller: _searchController,
              focusNode: _searchFocusNode,
              onChanged: provider.setSearchQuery,
              textInputAction: TextInputAction.search,
              style: AppTheme.serifStyle(
                fontSize: 15.5,
                color: colorScheme.onSurface,
              ),
              decoration: InputDecoration(
                hintText: _hintForScope(provider.searchScope),
                hintStyle: AppTheme.serifStyle(
                  fontSize: 15,
                  color: colorScheme.onSurfaceVariant,
                ),
                prefixIcon: Icon(
                  Icons.search,
                  size: 20,
                  color: colorScheme.onSurfaceVariant,
                ),
                suffixIcon: provider.searchQuery.isNotEmpty
                    ? IconButton(
                        tooltip: 'Effacer',
                        icon: const Icon(Icons.close, size: 18),
                        onPressed: () {
                          _searchController.clear();
                          provider.clearSearch();
                        },
                      )
                    : null,
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _buildFilterPill(
                label: 'Tous',
                isSelected: _activeTab == _HomeTab.all,
                colorScheme: colorScheme,
                onTap: () => setState(() => _activeTab = _HomeTab.all),
              ),
              const SizedBox(width: 8),
              _buildFilterPill(
                label: favorites.count > 0
                    ? 'Favoris (${favorites.count})'
                    : 'Favoris',
                isSelected: _activeTab == _HomeTab.favorites,
                colorScheme: colorScheme,
                onTap: () => setState(() => _activeTab = _HomeTab.favorites),
              ),
            ],
          ),
          if (isSearching) ...[
            const SizedBox(height: 10),
            _buildScopeSelector(provider, colorScheme),
          ],
          const SizedBox(height: 6),
        ],
      ),
    );
  }

  Widget _buildFilterPill({
    required String label,
    required bool isSelected,
    required ColorScheme colorScheme,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? colorScheme.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: AppTheme.serifStyle(
            fontSize: 14,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            color: isSelected
                ? colorScheme.onPrimary
                : colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }

  String _hintForScope(SearchScope scope) {
    switch (scope) {
      case SearchScope.all:
        return 'Numéro, titre ou paroles...';
      case SearchScope.title:
        return 'Rechercher dans les titres...';
      case SearchScope.number:
        return 'Numéro Fulfuldé ou H&L...';
      case SearchScope.lyrics:
        return 'Rechercher dans les paroles...';
    }
  }

  Widget _buildScopeSelector(HymnProvider provider, ColorScheme colorScheme) {
    const scopes = [
      (scope: SearchScope.all, label: 'Tout'),
      (scope: SearchScope.title, label: 'Titre'),
      (scope: SearchScope.number, label: 'Numéro'),
      (scope: SearchScope.lyrics, label: 'Paroles'),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: scopes.map((item) {
          final isSelected = provider.searchScope == item.scope;
          return Padding(
            padding: const EdgeInsets.only(right: 6),
            child: ChoiceChip(
              label: Text(item.label),
              selected: isSelected,
              visualDensity: VisualDensity.compact,
              onSelected: (_) => provider.setSearchScope(item.scope),
            ),
          );
        }).toList(),
      ),
    );
  }

  List<Widget> _buildSliverHymns(
    BuildContext context,
    HymnProvider provider,
    FavoritesProvider favorites,
    List<Hymn> displayedHymns,
    ColorScheme colorScheme,
  ) {
    if (provider.isLoading) {
      return const [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Center(child: CircularProgressIndicator()),
        ),
      ];
    }

    if (provider.errorMessage != null) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(provider.errorMessage!, textAlign: TextAlign.center),
            ),
          ),
        ),
      ];
    }

    if (displayedHymns.isEmpty) {
      final emptyMessage = _activeTab == _HomeTab.favorites
          ? 'Aucun cantique favori pour le moment.'
          : 'Aucun cantique trouvé pour cette recherche.';
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Text(
                emptyMessage,
                textAlign: TextAlign.center,
                style: AppTheme.serifStyle(
                  fontSize: 16,
                  fontStyle: FontStyle.italic,
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ),
        ),
      ];
    }

    return [
      SliverList.separated(
        itemCount: displayedHymns.length,
        separatorBuilder: (_, _) => Divider(
          height: 1,
          indent: 20,
          endIndent: 20,
          color: colorScheme.outlineVariant.withValues(alpha: 0.7),
        ),
        itemBuilder: (context, index) {
          final hymn = displayedHymns[index];
          return HymnTile(
            hymn: hymn,
            matchingSnippet: provider.getMatchingSnippet(hymn),
            isFavorite: favorites.isFavorite(hymn),
            onFavoriteToggle: () => favorites.toggleFavorite(hymn),
            onTap: () {
              _searchFocusNode.unfocus();
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) =>
                      ReaderScreen(hymns: displayedHymns, initialIndex: index),
                ),
              );
            },
          );
        },
      ),
    ];
  }
}
