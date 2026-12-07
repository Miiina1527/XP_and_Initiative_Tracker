import 'dart:convert';

import 'package:flutter/services.dart';

enum MonsterCatalog { custom, pathfinder, dnd5e, daggerheart }

class MonsterRepository {
  MonsterRepository({AssetBundle? bundle}) : _bundle = bundle ?? rootBundle;

  final AssetBundle _bundle;
  final Map<MonsterCatalog, Future<List<Map<String, dynamic>>>> _cache = {};

  Future<List<Map<String, dynamic>>> load(MonsterCatalog catalog) {
    return _cache.putIfAbsent(catalog, () => _load(catalog));
  }

  Future<List<Map<String, dynamic>>> _load(MonsterCatalog catalog) async {
    try {
      final json = await _bundle.loadString(
        'assets/data/${catalog.name}.json',
        cache: false,
      );
      final entries = jsonDecode(json) as List<dynamic>;
      return entries
          .map((entry) => Map<String, dynamic>.from(entry as Map))
          .toList();
    } catch (_) {
      _cache.remove(catalog);
      rethrow;
    }
  }
}

final monsterRepository = MonsterRepository();
