import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:xp_and_initiative_tracker/models/daggerheart_character.dart';
import 'package:xp_and_initiative_tracker/models/daggerheart_monster_buffer.dart';

void main() {
  late Directory directory;
  late Box<dynamic> box;

  const monster = DaggerheartCharacter(
    name: 'Test adversary',
    hp: 2,
    maxHp: 6,
    difficulty: 12,
    majorThreshold: 7,
    severeThreshold: 12,
    level: 2,
    stress: 1,
    maxStress: 3,
    isEnemy: true,
    type: 'Test',
    attack: 'Attack',
    moves: 'Move',
  );

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('tracker_buffer_test_');
    Hive.init(directory.path);
    box = await Hive.openBox('daggerheart_slot_0');
  });

  tearDown(() async {
    await Hive.close();
    await directory.delete(recursive: true);
  });

  test('buffer persists separately for each campaign and supports removal',
      () async {
    final otherBox = await Hive.openBox('daggerheart_slot_1');
    final buffer = DaggerheartMonsterBuffer(box);
    await buffer.add(monster);
    await buffer.add(monster.copyWith(name: 'Second'));
    expect(DaggerheartMonsterBuffer(otherBox).entries, isEmpty);

    await box.close();
    box = await Hive.openBox('daggerheart_slot_0');
    final reopened = DaggerheartMonsterBuffer(box);
    expect(reopened.entries.map((entry) => entry.name),
        ['Test adversary', 'Second']);
    await reopened.removeAt(0);
    expect(reopened.entries.single.name, 'Second');
    await reopened.clear();
    expect(reopened.entries, isEmpty);
  });

  test('sending creates independent enemies and clears only the queue',
      () async {
    final buffer = DaggerheartMonsterBuffer(box);
    final existing = monster.copyWith(name: 'Existing');
    await box.put('buffered_enemy_0', existing.toMap());
    await buffer.add(monster);
    await buffer.add(monster);

    await buffer.sendToData();

    expect(buffer.entries, isEmpty);
    expect(
        DaggerheartCharacter.fromMap(box.get('buffered_enemy_0') as Map).name,
        'Existing');
    final first =
        DaggerheartCharacter.fromMap(box.get('buffered_enemy_1') as Map);
    final second =
        DaggerheartCharacter.fromMap(box.get('buffered_enemy_2') as Map);
    expect(first.hp, 6);
    expect(first.stress, 0);
    expect(first.isEnemy, isTrue);
    expect(first.attack, 'Attack');
    expect(second.toMap(), first.toMap());
    await buffer.sendToData();
    expect(box.length, 4);
  });

  test('buffer and encounter retain the source stat block after reopening',
      () async {
    final source = <String, dynamic>{
      'name': 'Test adversary',
      'type': 'Test',
      'hp': '4',
      'difficulty': '12',
      'tier': '1',
      'stress': '2',
      'thresholds': '4/None',
      'attack': 'Test attack',
      'feature': [
        {'name': 'Test feature', 'text': 'Test description'},
      ],
    };
    await DaggerheartMonsterBuffer(box)
        .add(DaggerheartCharacter.fromAdversary(source));
    await box.close();
    box = await Hive.openBox('daggerheart_slot_0');
    final buffer = DaggerheartMonsterBuffer(box);
    expect(buffer.entries.single.adversarySource, source);
    await buffer.sendToData();
    await box.close();
    box = await Hive.openBox('daggerheart_slot_0');
    final restored =
        DaggerheartCharacter.fromMap(box.get('buffered_enemy_0') as Map);
    expect(restored.adversarySource, source);
    expect(restored.thresholdDisplay, '4/—');
  });
}
