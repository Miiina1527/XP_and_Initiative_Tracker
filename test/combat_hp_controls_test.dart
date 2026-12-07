import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:xp_and_initiative_tracker/widgets/combat_hp_controls.dart';

class _Loader extends AssetLoader {
  const _Loader();

  @override
  Future<Map<String, dynamic>> load(String path, Locale locale) async => {
        'heal': 'Heal',
        'deal_damage': 'Damage',
        'hp_amount': 'Amount',
        'invalid_value': 'Invalid',
        'cancel': 'Cancel',
        'apply': 'Apply',
        'error': 'Error',
      };
}

void main() {
  testWidgets('validates input and applies signed HP changes', (tester) async {
    final deltas = <int>[];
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
            body:
                CombatHpControls(onAdjust: (delta) async => deltas.add(delta)),
          ),
        ),
      ),
    ));
    await tester.pumpAndSettle();
    await tester.tap(find.text('-HP'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), '-2');
    await tester.tap(find.text('Apply'));
    await tester.pumpAndSettle();
    expect(find.text('Invalid'), findsOneWidget);
    expect(deltas, isEmpty);
    await tester.enterText(find.byType(TextFormField), '3');
    await tester.tap(find.text('Apply'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('+HP'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), '2');
    await tester.tap(find.text('Apply'));
    await tester.pumpAndSettle();
    expect(deltas, [-3, 2]);
  });
}
