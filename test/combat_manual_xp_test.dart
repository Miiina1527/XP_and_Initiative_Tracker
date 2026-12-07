import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:xp_and_initiative_tracker/models/jugador.dart';
import 'package:xp_and_initiative_tracker/providers/combate_provider.dart';
import 'package:xp_and_initiative_tracker/providers/jugadores_provider.dart';
import 'package:xp_and_initiative_tracker/screens/turno_screen.dart';
import 'package:xp_and_initiative_tracker/utils/calculoxp.dart';

class _Loader extends AssetLoader {
  const _Loader();

  @override
  Future<Map<String, dynamic>> load(String path, Locale locale) async => {
        'xp_unavailable': 'XP unavailable',
        'xp_manual_action': 'Manual XP',
        'xp_manual_per_player': 'XP per player',
        'invalid_value': 'Invalid',
        'cancel': 'Cancel',
        'apply': 'Apply',
        'end_combat_tooltip': 'End combat',
      };
}

class _Players extends JugadoresNotifier {
  _Players(super.box);

  @override
  void calcularYAcumularXpOficial({
    required SistemaJuego sistema,
    String? dificultadManual,
    Set<dynamic>? participantes,
    int? xpManualPorJugador,
  }) {
    if (xpManualPorJugador == null) {
      throw StateError('XP unavailable');
    }
    state = [
      for (final player in state)
        player.esEnemigo
            ? player
            : player.copyWith(gainedxp: player.gainedxp + xpManualPorJugador)
    ];
  }

  @override
  void guardarYReiniciarAcciones() {}

  @override
  void eliminarEnemigos() {
    state = state.where((player) => !player.esEnemigo).toList();
  }
}

void main() {
  late Directory directory;
  late Box<Jugador> box;
  late CombateNotifier combat;
  late _Players players;

  setUpAll(() async {
    directory = await Directory.systemTemp.createTemp('manual_xp_');
    Hive.init(directory.path);
    if (!Hive.isAdapterRegistered(0)) Hive.registerAdapter(JugadorAdapter());
    box = await Hive.openBox<Jugador>('jugadores');
    for (final entry in [
      ('Hero 1', 1, false),
      ('Hero 2', 2, false),
      ('Enemy', 1, true),
    ]) {
      await box.add(Jugador(
        nombre: entry.$1,
        hp: 10,
        maxHp: 10,
        ac: 10,
        nivel: entry.$2,
        esEnemigo: entry.$3,
      ));
    }
    combat = CombateNotifier()..iniciarCombate(box.values.toList());
    players = _Players(box);
  });
  tearDownAll(() async {
    await Hive.close();
    await directory.delete(recursive: true);
  });

  testWidgets(
      'manual XP validates input, supports cancellation and ends combat',
      (tester) async {
    await tester.pumpWidget(ProviderScope(
      overrides: [
        combateProvider.overrideWith((ref) => combat),
        jugadoresProvider.overrideWith((ref) => players),
      ],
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
            home: Builder(
              builder: (context) => ElevatedButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (_) =>
                        const TurnoScreen(sistema: SistemaJuego.pathfinder2e),
                  ),
                ),
                child: const Text('Open combat'),
              ),
            ),
          ),
        ),
      ),
    ));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Open combat'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('End combat'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('XP unavailable'), findsOneWidget);
    await tester.tap(find.text('Manual XP'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), '-1');
    await tester.tap(find.text('Apply'));
    await tester.pumpAndSettle();
    expect(find.text('Invalid'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(combat.state.combateActivo, isTrue);
    expect(box.length, 3);

    await tester.tap(find.byTooltip('End combat'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.text('Manual XP'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), '42');
    await tester.tap(find.text('Apply'));
    await tester.pumpAndSettle();
    expect(combat.state.combateActivo, isFalse);
    expect(players.state.map((player) => player.gainedxp), [42, 42]);
    expect(find.text('Open combat'), findsOneWidget);
  });
}
