import 'package:flutter/foundation.dart';
import '../core/utils/fulfulde_normalizer.dart';
import '../data/models/hymn_model.dart';
import '../data/repositories/hymn_repository.dart';

enum SearchScope { all, title, number, lyrics }

class HymnProvider extends ChangeNotifier {
  final HymnRepository _repository;

  HymnProvider({HymnRepository? repository})
    : _repository = repository ?? HymnRepository();

  List<Hymn> _hymns = [];
  String _searchQuery = '';
  SearchScope _searchScope = SearchScope.all;
  bool _isLoading = false;
  String? _errorMessage;

  List<Hymn> get hymns => _hymns;
  String get searchQuery => _searchQuery;
  SearchScope get searchScope => _searchScope;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  List<Hymn> get filteredHymns {
    final normalizedQuery = FulfuldeNormalizer.normalize(_searchQuery);
    if (normalizedQuery.isEmpty) {
      return _hymns;
    }

    final scoredResults = <({Hymn hymn, int score})>[];

    for (final hymn in _hymns) {
      final score = _computeRelevanceScore(hymn, normalizedQuery);
      if (score > 0) {
        scoredResults.add((hymn: hymn, score: score));
      }
    }

    scoredResults.sort((a, b) {
      final scoreComparison = b.score.compareTo(a.score);
      if (scoreComparison != 0) return scoreComparison;
      return a.hymn.id.compareTo(b.hymn.id);
    });

    return scoredResults.map((entry) => entry.hymn).toList();
  }

  int _computeRelevanceScore(Hymn hymn, String normalizedQuery) {
    final normalizedNumber = hymn.number.toLowerCase();
    final frenchNumber = hymn.frenchEquivalent?.toString() ?? '';
    final normalizedTitle = FulfuldeNormalizer.normalize(hymn.title);

    final matchesExactNumber =
        normalizedNumber == normalizedQuery || frenchNumber == normalizedQuery;
    final matchesPartialNumber =
        normalizedNumber.contains(normalizedQuery) ||
        frenchNumber.contains(normalizedQuery);

    final titleStartsWith = normalizedTitle.startsWith(normalizedQuery);
    final titleContains = normalizedTitle.contains(normalizedQuery);

    final chorusContains =
        hymn.chorus != null &&
        FulfuldeNormalizer.normalize(hymn.chorus!).contains(normalizedQuery);

    final stanzaContains = hymn.stanzas.any(
      (s) => FulfuldeNormalizer.normalize(s.text).contains(normalizedQuery),
    );

    switch (_searchScope) {
      case SearchScope.number:
        if (matchesExactNumber) return 100;
        if (matchesPartialNumber) return 80;
        return 0;

      case SearchScope.title:
        if (titleStartsWith) return 90;
        if (titleContains) return 70;
        return 0;

      case SearchScope.lyrics:
        if (chorusContains) return 40;
        if (stanzaContains) return 20;
        return 0;

      case SearchScope.all:
        if (matchesExactNumber) return 100;
        if (titleStartsWith) return 85;
        if (titleContains) return 70;
        if (matchesPartialNumber) return 60;
        if (chorusContains) return 35;
        if (stanzaContains) return 20;
        return 0;
    }
  }

  String? getMatchingSnippet(Hymn hymn) {
    final normalizedQuery = FulfuldeNormalizer.normalize(_searchQuery);
    if (normalizedQuery.isEmpty ||
        _searchScope == SearchScope.title ||
        _searchScope == SearchScope.number) {
      return null;
    }

    // Si le titre contient déjà le mot recherché, pas besoin d'extrait
    if (_searchScope == SearchScope.all &&
        FulfuldeNormalizer.normalize(hymn.title).contains(normalizedQuery)) {
      return null;
    }

    if (hymn.chorus != null) {
      for (final line in hymn.chorus!.split('\n')) {
        if (FulfuldeNormalizer.normalize(line).contains(normalizedQuery)) {
          return line.trim();
        }
      }
    }

    for (final stanza in hymn.stanzas) {
      for (final line in stanza.text.split('\n')) {
        if (FulfuldeNormalizer.normalize(line).contains(normalizedQuery)) {
          return line.trim();
        }
      }
    }

    return null;
  }

  Future<void> loadHymns() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _hymns = await _repository.loadHymns();
    } catch (e) {
      _errorMessage = 'Impossible de charger les cantiques : $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void setSearchQuery(String query) {
    if (_searchQuery == query) return;
    _searchQuery = query;
    notifyListeners();
  }

  void setSearchScope(SearchScope scope) {
    if (_searchScope == scope) return;
    _searchScope = scope;
    notifyListeners();
  }

  void clearSearch() {
    if (_searchQuery.isEmpty) return;
    _searchQuery = '';
    notifyListeners();
  }
}
