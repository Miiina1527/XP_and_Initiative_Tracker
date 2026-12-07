import 'package:flutter_test/flutter_test.dart';
import 'package:xp_and_initiative_tracker/models/daggerheart_character.dart';
import 'package:xp_and_initiative_tracker/utils/monster_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const character = DaggerheartCharacter(
    name: 'Test',
    hp: 6,
    maxHp: 6,
    difficulty: 12,
    majorThreshold: 7,
    severeThreshold: 12,
    level: 1,
    stress: 0,
    maxStress: 3,
    isEnemy: false,
  );

  test('damage marks HP according to the two thresholds', () {
    expect(character.applyDamage(0).hp, 6);
    expect(character.applyDamage(1).hp, 5);
    expect(character.applyDamage(6).hp, 5);
    expect(character.applyDamage(7).hp, 4);
    expect(character.applyDamage(11).hp, 4);
    expect(character.applyDamage(12).hp, 3);
    expect(character.copyWith(hp: 1).applyDamage(20).hp, 0);
    expect(() => character.applyDamage(-1), throwsArgumentError);
  });

  test('persisted character retains all Daggerheart fields', () {
    final updated = character.copyWith(classActions: 2, heroicActions: 1);
    final restored = DaggerheartCharacter.fromMap(updated.toMap());
    expect(restored.toMap(), updated.toMap());
  });

  test('older saved characters default action counts to zero', () {
    final oldMap = character.toMap()
      ..remove('classActions')
      ..remove('heroicActions');
    final restored = DaggerheartCharacter.fromMap(oldMap);
    expect(restored.classActions, 0);
    expect(restored.heroicActions, 0);
  });

  test('every supplied adversary converts and keeps its complete source data',
      () async {
    final catalog = await MonsterRepository().load(MonsterCatalog.daggerheart);
    expect(catalog, isNotEmpty);
    for (final source in catalog) {
      final converted = DaggerheartCharacter.fromAdversary(source);
      final restored = DaggerheartCharacter.fromMap(converted.toMap());
      expect(restored.adversarySource, source);
      expect(restored.isEnemy, isTrue);
      expect(restored.hp, restored.maxHp);
      expect(restored.hp, int.parse(source['hp'] as String));
      expect(restored.difficulty, int.parse(source['difficulty'] as String));
      expect(
          restored.thresholdDisplay,
          source['thresholds'] == 'None'
              ? '—'
              : (source['thresholds'] as String).replaceAll('None', '—'));
      expect(restored.stressLimitDisplay,
          source['stress'] == 'None' ? '—' : source['stress']);
      expect(restored.stress, 0);
    }
  });

  test('missing thresholds and stress remain explicit', () {
    final source = <String, dynamic>{
      'name': 'Test adversary',
      'type': 'Test',
      'hp': '1',
      'difficulty': '10',
      'tier': '1',
      'stress': 'None',
      'thresholds': 'None',
      'attack': 'Test attack',
    };
    final minion = DaggerheartCharacter.fromAdversary(source);
    expect(minion.thresholdDisplay, '—');
    expect(minion.stressLimitDisplay, '—');
    expect(minion.applyDamage(1).hp, 0);
    expect(minion.applyDamage(100).hp, 0);

    final partial = DaggerheartCharacter.fromAdversary({
      ...source,
      'hp': '4',
      'thresholds': '5/None',
      'stress': '2',
    });
    expect(partial.applyDamage(4).hp, 3);
    expect(partial.applyDamage(5).hp, 2);
    expect(partial.applyDamage(100).hp, 2);
    expect(partial.stressLimitDisplay, '2');
    expect(
      () =>
          DaggerheartCharacter.fromAdversary({...source, 'thresholds': 'bad'}),
      throwsFormatException,
    );
  });

  test('armor marks one slot and reduces damage by one severity', () {
    final armored = character.copyWith(maxArmor: 2);
    final damaged = armored.applyDamage(12, useArmor: true);
    expect(damaged.hp, 4);
    expect(damaged.armor, 1);
    final minor = damaged.applyDamage(1, useArmor: true);
    expect(minor.hp, 4);
    expect(minor.armor, 2);
    expect(() => minor.applyDamage(7, useArmor: true), throwsStateError);
    expect(minor.applyDamage(0, useArmor: true).armor, 2);
  });
}
