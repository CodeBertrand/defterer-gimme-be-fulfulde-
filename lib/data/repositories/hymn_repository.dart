import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/hymn_model.dart';

class HymnRepository {
  static const String _assetPath = 'assets/data/hymns_fulfulde.json';

  Future<List<Hymn>> loadHymns() async {
    final jsonString = await rootBundle.loadString(_assetPath);
    final List<dynamic> decoded = json.decode(jsonString) as List<dynamic>;
    final hymns = decoded
        .map((item) => Hymn.fromJson(item as Map<String, dynamic>))
        .toList();
    hymns.sort((a, b) => a.id.compareTo(b.id));
    return hymns;
  }
}
