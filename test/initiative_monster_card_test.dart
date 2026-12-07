import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:xp_and_initiative_tracker/models/jugador.dart';
import 'package:xp_and_initiative_tracker/providers/jugadores_provider.dart';
import 'package:xp_and_initiative_tracker/screens/iniciativa_screen.dart';

class _Loader extends AssetLoader {
  const _Loader();

  @override
  Future<Map<String, dynamic>> load(String path, Locale locale) async => {
        'initiative_title': 'Initiative',
        'enemy': 'Enemy',
        'attack': 'Attack',
        'start_combat_button': 'Start',
        'deal_damage': 'Damage',
        'hp_amount': 'Amount',
        'invalid_value': 'Invalid',
        'cancel': 'Cancel',
        'apply': 'Apply',
        'error': 'Error',
      };
}

class _Players extends JugadoresNotifier {
  _Players(super.box);

  @override
  Future<void> ajustarHp(dynamic key, int delta) async {
    final index = box.keys.toList().indexOf(key);
    final player = state[index];
    state = [
      for (var i = 0; i < state.length; i++)
        if (i == index)
          player.copyWith(hp: (player.hp + delta).clamp(0, player.maxHp))
        else
          state[i],
    ];
  }
}

void main() {
  late Directory directory;
  late Box<Jugador> box;

  setUpAll(() async {
    directory = await Directory.systemTemp.createTemp('initiative_card_');
    Hive.init(directory.path);
    if (!Hive.isAdapterRegistered(0)) Hive.registerAdapter(JugadorAdapter());
    box = await Hive.openBox<Jugador>('jugadores');
    await box.add(Jugador(
      nombre: 'Enemy',
      hp: 10,
      maxHp: 10,
      ac: 15,
      nivel: 1,
      esEnemigo: true,
      att: 'Strike +6',
    ));
  });
  tearDownAll(() async {
    await Hive.close();
    await directory.delete(recursive: true);
  });

  testWidgets('initiative card exposes attacks and adjusts its own HP',
      (tester) async {
    await tester.pumpWidget(ProviderScope(
      overrides: [jugadoresProvider.overrideWith((ref) => _Players(box))],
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
                  home: const IniciativaScreen(hideSistemaSelector: true),
                )),
      ),
    ));
    await tester.pumpAndSettle();
    expect(find.text('HP: 10/10 · AC: 15'), findsOneWidget);
    await tester.tap(find.text('Attack'));
    await tester.pumpAndSettle();
    expect(find.text('Strike +6'), findsOneWidget);
    await tester.tap(find.text('-HP'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), '3');
    await tester.tap(find.text('Apply'));
    await tester.pumpAndSettle();
    expect(find.text('HP: 7/10 · AC: 15'), findsOneWidget);
  });
}
