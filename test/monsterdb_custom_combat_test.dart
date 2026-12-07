import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:xp_and_initiative_tracker/models/monster.dart';
import 'package:xp_and_initiative_tracker/screens/monsterdb_screen.dart';
import 'package:xp_and_initiative_tracker/utils/monster_repository.dart';
import 'package:xp_and_initiative_tracker/widgets/monster_stat_block.dart';

class _Loader extends AssetLoader {
  const _Loader();

  @override
  Future<Map<String, dynamic>> load(String path, Locale locale) async => {
        'add_monster': 'Add monster',
        'monster_added_as_player': 'Added {}',
        'actions': 'Actions',
      };
}

void main() {
  late Directory directory;
  setUpAll(() async {
    directory = await Directory.systemTemp.createTemp('custom_monster_');
    Hive.init(directory.path);
    if (!Hive.isAdapterRegistered(1)) Hive.registerAdapter(MonsterAdapter());
    final box = await Hive.openBox<Monster>('custom_monsters');
    await box.add(Monster(
      name: 'Custom enemy',
      hp: 18,
      ac: 13,
      nivel: 2,
      xp: 450,
      initiative: 1,
      type: 'beast',
      srd: const MonsterStats(saves: {'fort': 4}).toMap(),
    ));
    await monsterRepository.load(MonsterCatalog.dnd5e);
  });
  tearDownAll(() async {
    await Hive.close();
    await directory.delete(recursive: true);
  });

  testWidgets('custom D&D monsters retain their XP and SRD data for combat',
      (tester) async {
    Map<String, dynamic>? added;
    await tester.pumpWidget(ProviderScope(
      child: EasyLocalization(
        supportedLocales: const [Locale('en')],
        startLocale: const Locale('en'),
        saveLocale: false,
        path: 'assets/translations',
        assetLoader: const _Loader(),
        child: Builder(
          builder: (context) => MaterialApp(
            locale: context.locale,
            supportedLocales: context.supportedLocales,
            localizationsDelegates: context.localizationDelegates,
            home: MonsterDbScreen(
              initialSistema: SistemaJuego.dnd5e,
              hideSistemaSelector: true,
              onAddMonster: (value) => added = value,
            ),
          ),
        ),
      ),
    ));
    await tester.pump();
    await tester.tap(find.text('Add monster').first);
    await tester.pump();
    final stored = added!['monsterData'] as Map;
    expect(stored['system'], 'dnd5e');
    expect(stored['xp'], 450);
    expect((stored['srd'] as Map)['saves'], {'fort': 4});
  });

  testWidgets('catalog builds visible cards lazily and remains searchable',
      (tester) async {
    await tester.pumpWidget(ProviderScope(
      child: EasyLocalization(
        supportedLocales: const [Locale('en')],
        startLocale: const Locale('en'),
        saveLocale: false,
        path: 'assets/translations',
        assetLoader: const _Loader(),
        child: Builder(
          builder: (context) => MaterialApp(
            locale: context.locale,
            supportedLocales: context.supportedLocales,
            localizationsDelegates: context.localizationDelegates,
            home: const MonsterDbScreen(
              initialSistema: SistemaJuego.dnd5e,
              hideSistemaSelector: true,
            ),
          ),
        ),
      ),
    ));
    await tester.pump();
    await tester
        .runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
    await tester.pump();
    final visibleCards = find.byType(MonsterStatBlock).evaluate().length;
    expect(visibleCards, greaterThan(1));
    expect(visibleCards, lessThan(30));
    final search = find.byWidgetPredicate((widget) =>
        widget is TextField &&
        widget.decoration?.labelText == 'search_name_type_cr');
    await tester.enterText(search, 'Horned Devil');
    await tester.pump();
    expect(
      find.byWidgetPredicate(
          (widget) => widget is Text && widget.data == 'Horned Devil'),
      findsOneWidget,
    );
  });
}
