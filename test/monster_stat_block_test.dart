import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:xp_and_initiative_tracker/models/monster.dart';
import 'package:xp_and_initiative_tracker/widgets/monster_stat_block.dart';

class _Loader extends AssetLoader {
  const _Loader();

  @override
  Future<Map<String, dynamic>> load(String path, Locale locale) async => {
        'level': 'Level',
        'initiative': 'Initiative',
        'type': 'Type',
        'moves': 'Moves',
        'actions': 'Actions',
        'monster_speed': 'Speed',
        'monster_immunities': 'Immunities',
        'monster_damage_vulnerabilities': 'Vulnerabilities',
        'monster_condition_immunities': 'Condition immunities',
        'monster_passive_perception': 'Passive Perception',
        'monster_perception': 'Perception',
        'monster_saving_throws': 'Saving Throws',
        'monster_senses': 'Senses',
        'monster_languages': 'Languages',
        'monster_features': 'Traits',
        'monster_bonus_actions': 'Bonus Actions',
        'monster_reactions': 'Reactions',
        'monster_legendary_actions': 'Legendary Actions',
        'strength': 'Strength',
        'dexterity': 'Dexterity',
        'constitution': 'Constitution',
        'intelligence': 'Intelligence',
        'wisdom': 'Wisdom',
        'charisma': 'Charisma',
      };
}

void main() {
  Widget app(Widget child) => EasyLocalization(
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
            home: Scaffold(body: SingleChildScrollView(child: child)),
          ),
        ),
      );

  testWidgets('Pathfinder shows typed defenses and action costs',
      (tester) async {
    await tester.pumpWidget(app(MonsterStatBlock(
      data: const {'hp': 20, 'ac': 17, 'nivel': 2, 'type': 'undead'},
      pathfinder: true,
      stats: const MonsterStats(
        rarity: 'rare',
        saves: {'fort': 8},
        immunities: ['poison'],
        damageVulnerabilities: ['fire'],
        conditionImmunities: ['frightened'],
        skills: {'Perception': 6},
        perception: 8,
        senses: 'darkvision 60 ft.',
        languages: 'Common',
        actions: [MonsterAction(name: 'Strike', description: 'Hit', cost: '2')],
      ),
    )));
    await tester.pumpAndSettle();
    expect(find.text('rare'), findsOneWidget);
    expect(find.text('FORT: 8'), findsOneWidget);
    expect(find.text('REF: -'), findsOneWidget);
    expect(find.text('Immunities: poison'), findsOneWidget);
    expect(find.text('Vulnerabilities: fire'), findsOneWidget);
    expect(find.text('Condition immunities: frightened'), findsOneWidget);
    expect(find.text('Senses: darkvision 60 ft.'), findsOneWidget);
    expect(find.text('Languages: Common'), findsOneWidget);
    expect(find.text('Perception: +6'), findsOneWidget);
    await tester.tap(find.text('Actions'));
    await tester.pumpAndSettle();
    expect(find.text('◆◆ Strike'), findsOneWidget);
  });

  testWidgets('5e preserves legacy text and marks missing statistics',
      (tester) async {
    await tester.pumpWidget(app(const MonsterStatBlock(
      data: {
        'nivel': 0.25,
        'hp': null,
        'ac': '12',
        'att': 'Existing attack',
        'movs': 'Existing details',
      },
      pathfinder: false,
      stats: MonsterStats(
        abilityScores: {'strength': 9},
        passivePerception: 16,
      ),
    )));
    await tester.pumpAndSettle();
    expect(find.text('CR: 0.25'), findsOneWidget);
    expect(find.text('HP: -'), findsOneWidget);
    expect(find.text('Speed: -'), findsOneWidget);
    expect(find.text('Strength: 9 (-1)'), findsOneWidget);
    expect(find.text('Dexterity: -'), findsOneWidget);
    expect(find.text('Passive Perception: 16'), findsOneWidget);
    expect(find.text('Moves: Existing details'), findsOneWidget);
    await tester.tap(find.text('Actions'));
    await tester.pumpAndSettle();
    expect(find.text('Existing attack'), findsOneWidget);
  });

  testWidgets('5e parses recovered metadata into collapsible sections',
      (tester) async {
    const data = {
      'name': 'Example',
      'hp': '42',
      'ac': '15',
      'nivel': 3,
      'initiative': 2,
      'att': 'Strike. Melee Weapon Attack +5.',
      'movs': 'Traits: Keen Sight. It sees well; '
          'Languages: Common; Senses: darkvision 60 ft., Passive Perception 14; '
          'Skills: Perception +4, Stealth +6; Saving Throws: Wis +3; '
          'Legendary Actions: The creature can take one legendary action.',
      'srd': {
        'abilityScores': {'strength': 14},
      },
    };
    final stats = MonsterStats.fromLegacyDnd(data);
    await tester.pumpWidget(app(MonsterStatBlock(
      data: data,
      pathfinder: false,
      stats: stats,
    )));
    await tester.pumpAndSettle();
    expect(find.text('Passive Perception: 14'), findsOneWidget);
    expect(find.text('Perception: +4'), findsOneWidget);
    expect(find.text('Saving Throws: Wis +3'), findsOneWidget);
    expect(find.text('Senses: darkvision 60 ft.'), findsOneWidget);
    expect(find.text('Languages: Common'), findsOneWidget);
    expect(find.textContaining('Moves:'), findsNothing);
    await tester.tap(find.text('Traits'));
    await tester.pumpAndSettle();
    expect(find.text('Keen Sight. It sees well'), findsOneWidget);
    await tester.tap(find.text('Legendary Actions'));
    await tester.pumpAndSettle();
    expect(
      find.text('The creature can take one legendary action.'),
      findsOneWidget,
    );
  });
}
