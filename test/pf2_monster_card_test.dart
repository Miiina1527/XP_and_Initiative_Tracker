import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:xp_and_initiative_tracker/widgets/pf2_monster_card.dart';

class _Loader extends AssetLoader {
  const _Loader();
  @override
  Future<Map<String, dynamic>> load(String path, Locale locale) async => {
        'pf2_normal': 'Normal',
        'pf2_elite': 'Elite',
        'pf2_weak': 'Weak',
        'pf2_adjustment_note': 'Attack {}; damage {}; limited {}',
        'pf2_xp_party_required': 'Party level required',
        'monster_missing_stats': 'HP and AC required',
        'add_monster': 'Add',
        'monster_added_as_player': 'Added {}',
        'action_only_available_from_datos': 'Unavailable',
        'level': 'Level',
        'initiative': 'Initiative',
        'actions': 'Actions',
        'moves': 'Moves',
      };
}

void main() {
  testWidgets('elite updates displayed and added combat statistics',
      (tester) async {
    Map<String, dynamic>? added;
    await tester.pumpWidget(EasyLocalization(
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
                home: Scaffold(
                    body: SingleChildScrollView(
                        child: Pf2MonsterCard(
                  data: const {
                    'name': 'Example',
                    'nivel': 2,
                    'hp': 25,
                    'ac': 16,
                    'att': 'Strike +10',
                    'srd': {
                      'saves': {'fort': 7}
                    },
                  },
                  partyLevel: 2,
                  onAdd: (value) => added = value,
                ))),
              )),
    ));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Normal'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Elite').last);
    await tester.pumpAndSettle();
    expect(find.text('Level: 3'), findsOneWidget);
    expect(find.text('HP: 40'), findsOneWidget);
    expect(find.text('AC: 18'), findsOneWidget);
    expect(find.text('FORT: 9'), findsOneWidget);
    expect(find.text('XP: 60'), findsOneWidget);
    expect(find.text('Attack +2; damage +2; limited +4'), findsOneWidget);
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();
    expect(added!['hp'], 40);
    expect(added!['ac'], 18);
    expect(added!['nivelClase1'], 3);
    expect(added!['att'], contains('Strike +10'));
    expect(added!['att'], contains('Attack +2; damage +2; limited +4'));
    final stored = added!['monsterData'] as Map;
    expect(((stored['srd'] as Map)['saves'] as Map)['fort'], 9);
    expect(stored['att'], contains('Attack +2'));
  });

  testWidgets('elite selection survives scrolling out of the viewport',
      (tester) async {
    await tester.pumpWidget(EasyLocalization(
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
          home: Scaffold(
            body: ListView.builder(
              itemCount: 20,
              itemBuilder: (context, index) => index == 0
                  ? Pf2MonsterCard(
                      data: const {
                        'name': 'Example',
                        'nivel': 2,
                        'hp': 25,
                        'ac': 16,
                      },
                      partyLevel: 2,
                      onAdd: null,
                    )
                  : const SizedBox(height: 200),
            ),
          ),
        ),
      ),
    ));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Normal'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Elite').last);
    await tester.pumpAndSettle();
    expect(find.text('HP: 40'), findsOneWidget);
    await tester.drag(find.byType(ListView), const Offset(0, -1800));
    await tester.pumpAndSettle();
    await tester.drag(find.byType(ListView), const Offset(0, 1800));
    await tester.pumpAndSettle();
    expect(find.text('HP: 40'), findsOneWidget);
  });
}
