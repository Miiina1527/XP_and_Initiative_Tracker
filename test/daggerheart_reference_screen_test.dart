import 'dart:convert';
import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:xp_and_initiative_tracker/main.dart';
import 'package:xp_and_initiative_tracker/screens/daggerheart_reference_screen.dart';

void main() {
  testWidgets('shows localized Daggerheart reference sections', (tester) async {
    final json = await tester.runAsync(
      () => File('assets/translations/es.json').readAsString(),
    );
    final translations = jsonDecode(json!) as Map<String, dynamic>;
    await tester.pumpWidget(
      EasyLocalization(
        supportedLocales: const [Locale('es')],
        startLocale: const Locale('es'),
        saveLocale: false,
        path: 'assets/translations',
        assetLoader: _TestLoader(translations),
        child: Builder(
          builder: (context) => MaterialApp(
            locale: context.locale,
            supportedLocales: context.supportedLocales,
            localizationsDelegates: context.localizationDelegates,
            home: const DaggerheartReferenceScreen(),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Pantalla del GM - Daggerheart'), findsOneWidget);
    await tester.tap(find.text('Tiradas de Acción'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Elige un rasgo del personaje'), findsOneWidget);

    await tester.tap(find.text('Descansos'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Descanso corto'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Atender heridas'), findsOneWidget);

    await tester.tap(find.text('Equipo'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ejemplos de recursos'));
    await tester.pumpAndSettle();
    expect(find.text('Comidas para el grupo por noche'), findsOneWidget);
  });

  testWidgets('home remains scrollable on a small screen', (tester) async {
    tester.view.physicalSize = const Size(360, 400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final json = await tester.runAsync(
      () => File('assets/translations/es.json').readAsString(),
    );
    final translations = jsonDecode(json!) as Map<String, dynamic>;
    await tester.pumpWidget(
      EasyLocalization(
        supportedLocales: const [Locale('es')],
        startLocale: const Locale('es'),
        saveLocale: false,
        path: 'assets/translations',
        assetLoader: _TestLoader(translations),
        child: Builder(
          builder: (context) => MaterialApp(
            locale: context.locale,
            supportedLocales: context.supportedLocales,
            localizationsDelegates: context.localizationDelegates,
            home: const HomeScreen(),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Pantalla del GM - Daggerheart'), findsNothing);
    await tester.scrollUntilVisible(
      find.text('Create character sheets'),
      100,
      scrollable: find.byType(Scrollable),
    );
    expect(tester.takeException(), isNull);
  });
}

class _TestLoader extends AssetLoader {
  final Map<String, dynamic> translations;

  const _TestLoader(this.translations);

  @override
  Future<Map<String, dynamic>> load(String path, Locale locale) async =>
      translations;
}
