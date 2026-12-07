import 'package:hive/hive.dart';

import 'daggerheart_character.dart';

class DaggerheartMonsterBuffer {
  static const storageKey = '_daggerheart_monster_buffer';
  final Box<dynamic> box;

  DaggerheartMonsterBuffer(this.box);

  List<DaggerheartCharacter> get entries {
    final stored = box.get(storageKey);
    if (stored == null) return [];
    return (stored as List)
        .map((value) => DaggerheartCharacter.fromMap(value as Map))
        .toList();
  }

  Future<void> add(DaggerheartCharacter character) async {
    final updated = entries..add(character);
    await box.put(storageKey, updated.map((entry) => entry.toMap()).toList());
  }

  Future<void> removeAt(int index) async {
    final updated = entries..removeAt(index);
    await box.put(storageKey, updated.map((entry) => entry.toMap()).toList());
  }

  Future<void> clear() => box.put(storageKey, <dynamic>[]);

  Future<void> sendToData() async {
    final queued = entries;
    if (queued.isEmpty) return;
    final updates = <dynamic, dynamic>{storageKey: <dynamic>[]};
    var nextId = 0;
    for (final entry in queued) {
      String key;
      do {
        key = 'buffered_enemy_${nextId++}';
      } while (box.containsKey(key) || updates.containsKey(key));
      updates[key] = entry
          .copyWith(
            hp: entry.maxHp,
            stress: 0,
            isEnemy: true,
          )
          .toMap();
    }
    await box.putAll(updates);
  }
}
