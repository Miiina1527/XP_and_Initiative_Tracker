import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:xp_and_initiative_tracker/screens/dice_roller_dialog.dart';

void main() {
  Future<void> openDice(WidgetTester tester) async {
    await tester.pumpWidget(
      EasyLocalization(
        supportedLocales: const [Locale('en')],
        startLocale: const Locale('en'),
        saveLocale: false,
        path: 'assets/translations',
        assetLoader: const _Translations(),
        child: Builder(
          builder: (context) => MaterialApp(
            locale: context.locale,
            supportedLocales: context.supportedLocales,
            localizationsDelegates: context.localizationDelegates,
            home: const Scaffold(body: DiceRollerDialog()),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('calculates an exact average for mixed dice', (tester) async {
    await openDice(tester);
    await tester.enterText(find.byKey(const ValueKey('dice_count_6')), '2');
    await tester.enterText(find.byKey(const ValueKey('dice_count_3')), '1');
    await tester.tap(find.text('Calculate average'));
    await tester.pumpAndSettle();
    expect(find.text('Calculate average: 9'), findsOneWidget);

    await tester.enterText(find.byKey(const ValueKey('dice_count_6')), '1');
    await tester.tap(find.text('Calculate average'));
    await tester.pumpAndSettle();
    expect(find.text('Calculate average: 5.5'), findsOneWidget);
  });

  testWidgets('rolls selected dice and rejects invalid counts', (tester) async {
    await openDice(tester);
    await tester.enterText(find.byKey(const ValueKey('dice_count_6')), '2');
    await tester.tap(find.text('Roll dice'));
    await tester.pumpAndSettle();
    final result = tester.widget<Text>(find.textContaining('2d6:')).data!;
    final match =
        RegExp(r'^2d6: (\d+), (\d+)\nTotal: (\d+)$').firstMatch(result);
    expect(match, isNotNull);
    final first = int.parse(match!.group(1)!);
    final second = int.parse(match.group(2)!);
    expect(first, inInclusiveRange(1, 6));
    expect(second, inInclusiveRange(1, 6));
    expect(int.parse(match.group(3)!), first + second);

    await tester.enterText(find.byKey(const ValueKey('dice_count_6')), '101');
    await tester.tap(find.text('Roll dice'));
    await tester.pumpAndSettle();
    expect(find.text('Invalid value (0-100)'), findsOneWidget);
    expect(find.textContaining('2d6:'), findsNothing);
  });

  testWidgets('dice dialog fits and scrolls on a small screen', (tester) async {
    tester.view.physicalSize = const Size(360, 400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await openDice(tester);
    await tester.tap(find.text('Calculate average'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Calculate average: 0'),
      120,
      scrollable: find.descendant(
        of: find.byType(SingleChildScrollView),
        matching: find.byType(Scrollable),
      ).first,
    );
    expect(tester.takeException(), isNull);
  });
}

class _Translations extends AssetLoader {
  const _Translations();

  @override
  Future<Map<String, dynamic>> load(String path, Locale locale) async => {
        'dice_title': 'Dice',
        'dice_count_label': 'Count',
        'dice_calculate_average': 'Calculate average',
        'dice_roll': 'Roll dice',
        'dice_result_total': 'Total',
        'invalid_value': 'Invalid value',
        'close': 'Close',
      };
}
