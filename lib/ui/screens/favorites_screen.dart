import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/favorites_provider.dart';
import '../../providers/hymn_provider.dart';
import '../widgets/hymn_tile.dart';
import 'reader_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final hymnProvider = context.watch<HymnProvider>();
    final favoritesProvider = context.watch<FavoritesProvider>();
    final favoriteHymns = favoritesProvider.getFavoriteHymns(
      hymnProvider.hymns,
    );
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Favoris'),
        actions: [
          if (favoriteHymns.isNotEmpty)
            IconButton(
              tooltip: 'Vider les favoris',
              icon: const Icon(Icons.delete_outline),
              onPressed: () => _confirmClear(context, favoritesProvider),
            ),
        ],
      ),
      body: favoriteHymns.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.favorite_border,
                      size: 56,
                      color: colorScheme.outline,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Aucun cantique favori',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Ouvrez un cantique et appuyez sur le cœur en haut à droite pour le retrouver rapidement ici.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: colorScheme.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
            )
          : ListView.separated(
              itemCount: favoriteHymns.length,
              separatorBuilder: (_, _) => const Divider(height: 1, indent: 80),
              itemBuilder: (context, index) {
                final hymn = favoriteHymns[index];
                return HymnTile(
                  hymn: hymn,
                  isFavorite: true,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => ReaderScreen(
                          hymns: favoriteHymns,
                          initialIndex: index,
                        ),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }

  Future<void> _confirmClear(
    BuildContext context,
    FavoritesProvider favoritesProvider,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Supprimer tous les favoris ?'),
        content: const Text(
          'Tous vos cantiques enregistrés seront retirés de cette liste.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await favoritesProvider.clearFavorites();
    }
  }
}
