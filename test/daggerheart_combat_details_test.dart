import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:xp_and_initiative_tracker/widgets/daggerheart_combat_details.dart';

class _Loader extends AssetLoader {
  const _Loader();

  @override
  Future<Map<String, dynamic>> load(String path, Locale locale) async => {
        'attack': 'Attack',
        'dh_features': 'Features',
      };
}

void main() {
  testWidgets('combat quick details expose the attack and expandable features',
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
          home: const Scaffold(
            body: DaggerheartCombatDetails(
              source: {
                'attack': 'Claws',
                'atk': '+3',
                'range': 'Close',
                'damage': '1d12+2 physical',
                'feature': [
                  {'name': 'Relentless', 'text': 'A quick action.'}
                ],
              },
            ),
          ),
        ),
      ),
    ));
    await tester.pumpAndSettle();
    expect(find.text('Attack: Claws +3'), findsOneWidget);
    expect(find.text('Close · 1d12+2 physical'), findsOneWidget);
    await tester.tap(find.text('Features'));
    await tester.pumpAndSettle();
    expect(find.text('Relentless'), findsOneWidget);
    expect(find.text('A quick action.'), findsOneWidget);
  });
}
