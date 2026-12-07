import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:xp_and_initiative_tracker/models/monster.dart';
import 'package:xp_and_initiative_tracker/utils/monster_repository.dart';

class TestBundle extends CachingAssetBundle {
  final List<String> requests = [];
  bool fail = false;

  @override
  Future<ByteData> load(String key) async {
    requests.add(key);
    if (fail) throw StateError('unavailable');
    final bytes =
        utf8.encode('[{"name":"Example","feature":[{"name":"Test"}]}]');
    return ByteData.sublistView(Uint8List.fromList(bytes));
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('loads only the requested catalog and reuses the result', () async {
    final bundle = TestBundle();
    final repository = MonsterRepository(bundle: bundle);
    expect(bundle.requests, isEmpty);
    final first = repository.load(MonsterCatalog.pathfinder);
    final second = repository.load(MonsterCatalog.pathfinder);
    expect(identical(first, second), isTrue);
    final result = await first;
    expect(result.single['feature'], [
      {'name': 'Test'}
    ]);
    expect(bundle.requests, ['assets/data/pathfinder.json']);
    await repository.load(MonsterCatalog.dnd5e);
    expect(bundle.requests,
        ['assets/data/pathfinder.json', 'assets/data/dnd5e.json']);
  });

  test('reports load failures and allows a retry', () async {
    final bundle = TestBundle()..fail = true;
    final repository = MonsterRepository(bundle: bundle);
    await expectLater(
        repository.load(MonsterCatalog.daggerheart), throwsStateError);
    bundle.fail = false;
    expect((await repository.load(MonsterCatalog.daggerheart)).single['name'],
        'Example');
    expect(bundle.requests.length, 2);
  });

  test('bundled catalogs load successfully', () async {
    final repository = MonsterRepository();
    for (final catalog in MonsterCatalog.values) {
      final monsters = await repository.load(catalog);
      expect(monsters, isNotEmpty);
      expect(monsters.first['name'], isNotEmpty);
    }
  });

  test('D&D catalog preserves verified SRD statistics and missing data',
      () async {
    final catalog = await MonsterRepository().load(MonsterCatalog.dnd5e);
    final devil =
        catalog.singleWhere((entry) => entry['name'] == 'Horned Devil');
    final stats = devil['srd'] as Map;
    expect(devil['hp'], '178');
    expect((stats['abilityScores'] as Map).length, 6);
    expect(stats['speed'], isNotEmpty);
    final owlbear = catalog.singleWhere((entry) => entry['name'] == 'Owlbear');
    final owlbearStats = owlbear['srd'] as Map;
    expect(owlbearStats['speed'], '40 ft.');
    expect((owlbearStats['abilityScores'] as Map)['strength'], 20);
    expect(catalog.singleWhere((entry) => entry['name'] == 'Frog')['xp'], 0);
    expect(
        catalog.singleWhere((entry) => entry['name'] == 'Sea Horse')['xp'], 0);
    expect(catalog.where((entry) => entry.containsKey('srd')).length, 312);
    final werebear =
        catalog.singleWhere((entry) => entry['name'] == 'Werebear');
    expect(werebear['xp'], 1800);
    expect(
        ((werebear['srd'] as Map)['abilityScores'] as Map)['strength'], 19);
    final unmatched = catalog.firstWhere((entry) => !entry.containsKey('srd'));
    expect(unmatched['srd'], isNull);
  });

  test('PF2e low-level creatures preserve legacy negative levels', () async {
    final catalog = await MonsterRepository().load(MonsterCatalog.pathfinder);
    final goblin =
        catalog.singleWhere((entry) => entry['name'] == 'Goblin Warrior');
    final zombie =
        catalog.singleWhere((entry) => entry['name'] == 'Zombie Shambler');
    expect(goblin['nivel'], -1);
    expect(goblin['initiative'], 2);
    final stats = MonsterStats.fromMap(goblin['srd'] as Map);
    expect(stats.size, 'Small');
    expect(stats.perception, 2);
    expect(stats.skills, {
      'Acrobatics': 5,
      'Athletics': 2,
      'Nature': 1,
      'Stealth': 5,
    });
    expect(stats.saves, {'fort': 5, 'ref': 7, 'will': 3});
    expect(zombie['nivel'], -1);
  });
}
