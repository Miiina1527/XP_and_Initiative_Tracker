import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:xp_and_initiative_tracker/models/monster.dart';

class _LegacyMonsterAdapter extends TypeAdapter<Monster> {
  @override
  int get typeId => 1;

  @override
  Monster read(BinaryReader reader) => throw UnsupportedError('write only');

  @override
  void write(BinaryWriter writer, Monster monster) {
    writer
      ..writeByte(9)
      ..writeByte(0)
      ..write(monster.name)
      ..writeByte(1)
      ..write(monster.hp)
      ..writeByte(2)
      ..write(monster.ac)
      ..writeByte(3)
      ..write(monster.nivel)
      ..writeByte(4)
      ..write(monster.xp)
      ..writeByte(5)
      ..write(monster.initiative)
      ..writeByte(6)
      ..write(monster.att)
      ..writeByte(7)
      ..write(monster.movs)
      ..writeByte(8)
      ..write(monster.type);
  }
}

void main() {
  test('reads old Hive records and persists typed SRD fields', () async {
    final directory = await Directory.systemTemp.createTemp('monster_model_');
    Hive.init(directory.path);
    try {
      Hive.registerAdapter(_LegacyMonsterAdapter(), override: true);
      var box = await Hive.openBox<Monster>('monsters');
      await box.add(Monster(
        name: 'Old',
        hp: 10,
        ac: 12,
        nivel: 1,
        xp: 5,
        initiative: 2,
        type: 'test',
      ));
      await box.close();
      Hive.registerAdapter(MonsterAdapter(), override: true);
      box = await Hive.openBox<Monster>('monsters');
      final old = box.getAt(0)!;
      expect(old.name, 'Old');
      expect(old.stats, isNull);
      const stats = MonsterStats(
        abilityScores: {'strength': 9},
        saves: {'fort': 7},
        damageVulnerabilities: ['fire'],
        conditionImmunities: ['frightened'],
        skills: {'Perception': 5},
        perception: 12,
        passivePerception: 15,
        senses: 'darkvision 60 ft.',
        languages: 'Common',
        actions: [MonsterAction(name: 'Strike', description: 'Hit', cost: '1')],
      );
      await box.putAt(0, old.copyWith(srd: stats.toMap()).copyWith(hp: 9));
      await box.close();
      box = await Hive.openBox<Monster>('monsters');
      expect(box.getAt(0)!.hp, 9);
      expect(box.getAt(0)!.stats!.abilityScores, {'strength': 9});
      expect(box.getAt(0)!.stats!.saves, {'fort': 7});
      expect(box.getAt(0)!.stats!.damageVulnerabilities, ['fire']);
      expect(box.getAt(0)!.stats!.conditionImmunities, ['frightened']);
      expect(box.getAt(0)!.stats!.skills, {'Perception': 5});
      expect(box.getAt(0)!.stats!.perception, 12);
      expect(box.getAt(0)!.stats!.passivePerception, 15);
      expect(box.getAt(0)!.stats!.senses, 'darkvision 60 ft.');
      expect(box.getAt(0)!.stats!.languages, 'Common');
      expect(box.getAt(0)!.stats!.actions.single.cost, '1');
    } finally {
      await Hive.close();
      await directory.delete(recursive: true);
    }
  });
}
