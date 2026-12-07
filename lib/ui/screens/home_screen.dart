import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/models/hymn_model.dart';
import '../../providers/favorites_provider.dart';
import '../../providers/hymn_provider.dart';
import '../widgets/fulfulde_keyboard_bar.dart';
import '../widgets/hymn_tile.dart';
import '../widgets/numeric_jump_modal.dart';
import 'reader_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();
  bool _isSearchFocused = false;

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
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => NumericJumpModal(hymns: allHymns),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HymnProvider>();
    final favorites = context.watch<FavoritesProvider>();
    final displayedHymns = provider.filteredHymns;

    return Scaffold(
      appBar: AppBar(title: const Text('Deftere Gimɗi'), centerTitle: false),
      floatingActionButton: provider.hymns.isNotEmpty
          ? FloatingActionButton(
              tooltip: 'Accès rapide par numéro',
              onPressed: () => _openNumericJumpModal(provider.hymns),
              child: const Icon(Icons.dialpad),
            )
          : null,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: TextField(
              controller: _searchController,
              focusNode: _searchFocusNode,
              onChanged: provider.setSearchQuery,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: _hintForScope(provider.searchScope),
                prefixIcon: const Icon(Icons.search),
                suffixIcon: provider.searchQuery.isNotEmpty
                    ? IconButton(
                        tooltip: 'Effacer',
                        icon: const Icon(Icons.close),
                        onPressed: () {
                          _searchController.clear();
                          provider.clearSearch();
                        },
                      )
                    : null,
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),
          if (provider.searchQuery.isNotEmpty || _isSearchFocused)
            _buildScopeSelector(provider),
          Expanded(
            child: _buildList(context, provider, favorites, displayedHymns),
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

  String _hintForScope(SearchScope scope) {
    switch (scope) {
      case SearchScope.all:
        return 'Numéro, titre ou paroles...';
      case SearchScope.title:
        return 'Rechercher uniquement dans les titres...';
      case SearchScope.number:
        return 'Numéro Fulfuldé ou H&L Français...';
      case SearchScope.lyrics:
        return 'Rechercher dans les paroles...';
    }
  }

  Widget _buildScopeSelector(HymnProvider provider) {
    const scopes = [
      (scope: SearchScope.all, label: 'Tout'),
      (scope: SearchScope.title, label: 'Titre'),
      (scope: SearchScope.number, label: 'Numéro'),
      (scope: SearchScope.lyrics, label: 'Paroles'),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      child: Row(
        children: scopes.map((item) {
          final isSelected = provider.searchScope == item.scope;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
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

  Widget _buildList(
    BuildContext context,
    HymnProvider provider,
    FavoritesProvider favorites,
    List<Hymn> displayedHymns,
  ) {
    if (provider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (provider.errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(provider.errorMessage!, textAlign: TextAlign.center),
        ),
      );
    }

    if (displayedHymns.isEmpty) {
      return const Center(
        child: Text('Aucun cantique trouvé pour cette recherche.'),
      );
    }

    return ListView.separated(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      itemCount: displayedHymns.length,
      separatorBuilder: (_, _) => const Divider(height: 1, indent: 80),
      itemBuilder: (context, index) {
        final hymn = displayedHymns[index];
        return HymnTile(
          hymn: hymn,
          matchingSnippet: provider.getMatchingSnippet(hymn),
          isFavorite: favorites.isFavorite(hymn),
          onTap: () {
            _searchFocusNode.unfocus();
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => ReaderScreen(
                  hymns: provider.filteredHymns,
                  initialIndex: index,
                ),
              ),
            );
          },
        );
      },
    );
  }
}
