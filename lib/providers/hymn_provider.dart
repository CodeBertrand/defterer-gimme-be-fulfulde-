import 'package:flutter/foundation.dart';
import '../data/models/hymn_model.dart';
import '../data/repositories/hymn_repository.dart';

class HymnProvider extends ChangeNotifier {
  final HymnRepository _repository;

  HymnProvider({HymnRepository? repository})
    : _repository = repository ?? HymnRepository();

  List<Hymn> _hymns = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Hymn> get hymns => _hymns;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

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
}
