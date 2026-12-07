import 'dart:convert';
import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:xp_and_initiative_tracker/main.dart';
import 'package:xp_and_initiative_tracker/models/campaign.dart';
import 'package:xp_and_initiative_tracker/screens/daggerheart_campaign_screen.dart';
import 'package:xp_and_initiative_tracker/screens/daggerheart_reference_screen.dart';

class _Loader extends AssetLoader {
  const _Loader(this.translations);
  final Map<String, dynamic> translations;

  @override
  Future<Map<String, dynamic>> load(String path, Locale locale) async =>
      translations;
}

void main() {
  late Directory directory;
  final translations = <String, Map<String, dynamic>>{};
  const prefixes = {
    'en': 'Campaign',
    'es': 'Campaña',
    'fr': 'Campagne',
    'de': 'Kampagne',
    'it': 'Campagna',
    'ja': 'キャンペーン',
  };

  setUpAll(() async {
    directory = await Directory.systemTemp.createTemp('campaign_navigation_');
    Hive.init(directory.path);
    if (!Hive.isAdapterRegistered(10)) Hive.registerAdapter(CampaignAdapter());
    await Hive.openBox('campaigns');
    await Hive.openBox('daggerheart_slot_0');
    await Hive.openBox('daggerheart_monsters_slot_0');
    for (final language in prefixes.keys) {
      final json =
          await File('assets/translations/$language.json').readAsString();
      translations[language] = jsonDecode(json) as Map<String, dynamic>;
    }
  });

  tearDownAll(() async {
    await Hive.close();
    await directory.delete(recursive: true);
  });

  Widget app(String language, Widget home) => ProviderScope(
        child: EasyLocalization(
          supportedLocales: [Locale(language)],
          startLocale: Locale(language),
          saveLocale: false,
          path: 'assets/translations',
          assetLoader: _Loader(translations[language]!),
          child: Builder(
            builder: (context) => MaterialApp(
              locale: context.locale,
              supportedLocales: context.supportedLocales,
              localizationsDelegates: context.localizationDelegates,
              home: home,
            ),
          ),
        ),
      );

  for (final entry in prefixes.entries) {
    for (final orientation in ['portrait', 'landscape']) {
      testWidgets('${entry.key} numbers all slots in $orientation',
          (tester) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = orientation == 'portrait'
            ? const Size(800, 1200)
            : const Size(1400, 800);
        addTearDown(tester.view.resetDevicePixelRatio);
        addTearDown(tester.view.resetPhysicalSize);
        await tester.pumpWidget(app(entry.key, const CampaignSelectorScreen()));
        await tester.pumpAndSettle();
        for (var index = 1; index <= 4; index++) {
          expect(find.text('${entry.value} $index'), findsOneWidget);
        }
      });
    }
  }

  testWidgets('Daggerheart campaign opens its GM reference', (tester) async {
    await tester.runAsync(() => Hive.box('campaigns').put('slots', [
          Campaign(slot: 0, name: 'Test', system: 'daggerheart'),
          null,
          null,
          null,
        ]));
    await tester.pumpWidget(
        app('es', const DaggerheartCampaignScreen(campaignSlot: 0)));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Pantalla del GM'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Pantalla del GM'));
    await tester.pumpAndSettle();
    expect(find.byType(DaggerheartReferenceScreen), findsOneWidget);
  });
}
