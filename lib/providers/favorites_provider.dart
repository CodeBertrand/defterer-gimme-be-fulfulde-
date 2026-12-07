import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/models/hymn_model.dart';

class FavoritesProvider extends ChangeNotifier {
  static const String _favoritesKey = 'favorite_hymn_ids';

  final Set<String> _favoriteIds = <String>{};

  Set<String> get favoriteIds => Set.unmodifiable(_favoriteIds);
  int get count => _favoriteIds.length;

  bool isFavorite(Hymn hymn) {
    return _favoriteIds.contains(hymn.id.toString());
  }

  List<Hymn> getFavoriteHymns(List<Hymn> allHymns) {
    return allHymns
        .where((hymn) => _favoriteIds.contains(hymn.id.toString()))
        .toList();
  }

  Future<void> loadFavorites() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedIds = prefs.getStringList(_favoritesKey);
      if (savedIds != null) {
        _favoriteIds
          ..clear()
          ..addAll(savedIds);
        notifyListeners();
      }
    } catch (_) {
      // Conservation de l'état vide si le stockage n'est pas disponible
    }
  }

  Future<void> toggleFavorite(Hymn hymn) async {
    final id = hymn.id.toString();
    if (_favoriteIds.contains(id)) {
      _favoriteIds.remove(id);
    } else {
      _favoriteIds.add(id);
    }
    notifyListeners();
    await _persist();
  }

  Future<void> clearFavorites() async {
    if (_favoriteIds.isEmpty) return;
    _favoriteIds.clear();
    notifyListeners();
    await _persist();
  }

  Future<void> _persist() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(_favoritesKey, _favoriteIds.toList());
    } catch (_) {}
  }
}
