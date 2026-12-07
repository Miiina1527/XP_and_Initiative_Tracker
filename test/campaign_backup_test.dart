import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:xp_and_initiative_tracker/models/campaign.dart';
import 'package:xp_and_initiative_tracker/models/jugador.dart';
import 'package:xp_and_initiative_tracker/models/monster.dart';
import 'package:xp_and_initiative_tracker/utils/campaign_backup.dart';

void main() {
  late Directory directory;

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('campaign_backup_');
    Hive.init(directory.path);
    if (!Hive.isAdapterRegistered(0)) Hive.registerAdapter(JugadorAdapter());
    if (!Hive.isAdapterRegistered(1)) Hive.registerAdapter(MonsterAdapter());
    if (!Hive.isAdapterRegistered(10)) Hive.registerAdapter(CampaignAdapter());
  });

  tearDown(() async {
    await Hive.close();
    await directory.delete(recursive: true);
  });

  test('restores campaign records, binary images and conditions', () async {
    final campaigns = await Hive.openBox('campaigns');
    final players = await Hive.openBox<Jugador>('jugadores_slot_0');
    final backgrounds = await Hive.openBox('fondos_slot_0');
    final daggerheart = await Hive.openBox('daggerheart_slot_1');
    final monsters = await Hive.openBox<Monster>('custom_monsters_slot_0');
    final date = DateTime.utc(2025, 1, 2);
    await campaigns.put('slots', [
      Campaign(slot: 0, name: 'Original', system: 'pf2', createdAt: date),
      Campaign(slot: 1, name: 'DH', system: 'daggerheart', createdAt: date),
      null,
      null,
    ]);
    await players.put(
        7,
        Jugador(
          nombre: 'Hero',
          hp: 8,
          maxHp: 10,
          ac: 15,
          nivel: 2,
          esEnemigo: false,
          condiciones: {'Prone': 2},
          monsterData: {
            'system': 'dnd5e',
            'nivel': 0.25,
            'srd': const MonsterStats(abilityScores: {'strength': 9}).toMap(),
          },
        ));
    await players.close();
    final reopenedPlayers = await Hive.openBox<Jugador>('jugadores_slot_0');
    expect(reopenedPlayers.get(7)!.monsterData!['nivel'], 0.25);
    await backgrounds.put('fondoHome', Uint8List.fromList([0, 1, 255]));
    await daggerheart.put('character', {'name': 'Test', 'hp': 5});
    await monsters.add(Monster(
      name: 'Custom',
      hp: 20,
      ac: 15,
      nivel: 2,
      xp: 0,
      initiative: 1,
      type: 'test',
      srd: const MonsterStats(
        saves: {'fort': 7},
        actions: [
          MonsterAction(name: 'Test', description: 'Attack', cost: '1')
        ],
      ).toMap(),
    ));
    final backup = CampaignBackup();
    final json = await backup.exportJson();

    await campaigns.put('slots', [null, null, null, null]);
    await reopenedPlayers.clear();
    await backgrounds.clear();
    await daggerheart.clear();
    await monsters.clear();
    await backup.restore(json);
    final restored = (campaigns.get('slots') as List).first as Campaign;
    expect(restored.name, 'Original');
    expect(restored.createdAt, date);
    expect(reopenedPlayers.get(7)!.condiciones, {'Prone': 2});
    expect(reopenedPlayers.get(7)!.monsterData!['nivel'], 0.25);
    expect(
      MonsterStats.fromMap(reopenedPlayers.get(7)!.monsterData!['srd'] as Map)
          .abilityScores['strength'],
      9,
    );
    expect(backgrounds.get('fondoHome'), Uint8List.fromList([0, 1, 255]));
    expect(daggerheart.get('character'), {'name': 'Test', 'hp': 5});
    expect(monsters.getAt(0)!.stats!.saves, {'fort': 7});
    expect(monsters.getAt(0)!.stats!.actions.single.cost, '1');
  });

  test('rejects invalid backups before replacing any data', () async {
    final campaigns = await Hive.openBox('campaigns');
    await campaigns.put('slots', [null, null, null, null]);
    final backup = CampaignBackup();
    final json = jsonDecode(await backup.exportJson()) as Map<String, dynamic>;
    (json['boxes'] as Map).remove('settings');
    expect(() => backup.validate(jsonEncode(json)), throwsFormatException);
    await expectLater(backup.restore(jsonEncode(json)), throwsFormatException);
    expect(campaigns.get('slots'), [null, null, null, null]);
  });

  test('accepts old monster backups without SRD data and rejects invalid SRD',
      () async {
    final monsters = await Hive.openBox<Monster>('custom_monsters');
    await monsters.add(Monster(
      name: 'Old',
      hp: 10,
      ac: 12,
      nivel: 1,
      xp: 0,
      initiative: 0,
      type: 'test',
      srd: const MonsterStats(saves: {'fort': 7}).toMap(),
    ));
    final backup = CampaignBackup();
    final root = jsonDecode(await backup.exportJson()) as Map<String, dynamic>;
    final entries = (root['boxes'] as Map)['custom_monsters'] as List;
    final encodedMonster = entries.single[1] as Map;
    final fields = (encodedMonster['value'] as Map)['value'] as List;
    fields.removeWhere((pair) => pair[0] == 'srd');
    await backup.restore(jsonEncode(root));
    expect(monsters.getAt(0)!.stats, isNull);

    fields.add([
      'srd',
      {
        'type': 'map',
        'value': [
          [
            'saves',
            {
              'type': 'map',
              'value': [
                ['fort', 'invalid']
              ]
            }
          ]
        ]
      }
    ]);
    await expectLater(
        backup.restore(jsonEncode(root)), throwsA(isA<TypeError>()));
    expect(monsters.getAt(0)!.name, 'Old');
    expect(monsters.getAt(0)!.stats, isNull);
  });

  test('accepts player backups created before conditions and monster data',
      () async {
    final players = await Hive.openBox<Jugador>('jugadores');
    await players.add(Jugador(
      nombre: 'Old player',
      hp: 10,
      maxHp: 10,
      ac: 10,
      nivel: 1,
      esEnemigo: false,
    ));
    final backup = CampaignBackup();
    final root = jsonDecode(await backup.exportJson()) as Map<String, dynamic>;
    final entries = (root['boxes'] as Map)['jugadores'] as List;
    final fields = (entries.single[1]['value'] as Map)['value'] as List;
    fields.removeWhere(
        (pair) => pair[0] == 'condiciones' || pair[0] == 'monsterData');
    await backup.restore(jsonEncode(root));
    expect(players.getAt(0)!.condiciones, isEmpty);
    expect(players.getAt(0)!.monsterData, isNull);
  });
}
