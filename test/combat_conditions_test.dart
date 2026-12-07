import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:xp_and_initiative_tracker/models/jugador.dart';
import 'package:xp_and_initiative_tracker/providers/combate_provider.dart';
import 'package:xp_and_initiative_tracker/providers/jugadores_provider.dart';
import 'package:xp_and_initiative_tracker/utils/calculoxp.dart';

Jugador combatant(String name, int initiative, Map<String, int> conditions) =>
    Jugador(
      nombre: name,
      hp: 10,
      maxHp: 10,
      ac: 10,
      nivel: 1,
      esEnemigo: true,
      iniciativa: initiative,
      condiciones: conditions,
    );

class LegacyJugadorAdapter extends JugadorAdapter {
  @override
  void write(BinaryWriter writer, Jugador obj) {
    final values = [
      obj.nombre,
      obj.hp,
      obj.maxHp,
      obj.ac,
      obj.nivel,
      obj.esEnemigo,
      obj.accionesClase,
      obj.accionesHeroicas,
      obj.danoHecho,
      obj.xp,
      obj.died,
      obj.accionesClaseAcumuladas,
      obj.accionesHeroicasAcumuladas,
      obj.gainedxp,
      obj.iniciativa,
      obj.xpAcumulada,
      obj.att,
      obj.movs,
    ];
    writer.writeByte(values.length);
    for (var index = 0; index < values.length; index++) {
      writer
        ..writeByte(index)
        ..write(values[index]);
    }
  }
}

void main() {
  late Directory directory;
  late Box<Jugador> box;

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('combat_conditions_');
    Hive.init(directory.path);
    if (!Hive.isAdapterRegistered(0)) Hive.registerAdapter(JugadorAdapter());
    box = await Hive.openBox<Jugador>('combatants');
  });

  tearDown(() async {
    await Hive.close();
    await directory.delete(recursive: true);
  });

  test('conditions expire on the affected turn and survive reopening',
      () async {
    await box.add(combatant('Same name', 20, {'Frightened': 2, 'Prone': 1}));
    await box.add(
      combatant('Same name', 10, {'Poisoned': 3}).copyWith(esEnemigo: false),
    );
    final firstKey = box.keyAt(0);
    final secondKey = box.keyAt(1);
    final combat = CombateNotifier()..iniciarCombate(box.values.toList());
    final players = JugadoresNotifier(box);

    await combat.siguienteTurno((key) async {
      final current = box.get(key)!;
      await players.actualizarCondiciones(key, current.condicionesTrasTurno());
    });

    expect(combat.state.clavesIniciativa[combat.state.turnoActual], secondKey);
    expect(box.get(firstKey)!.condiciones, {'Frightened': 1});
    expect(box.get(secondKey)!.condiciones, {'Poisoned': 3});

    Future<void> finish(dynamic key) async {
      final current = box.get(key)!;
      await players.actualizarCondiciones(key, current.condicionesTrasTurno());
    }

    await combat.siguienteTurno(finish);
    await combat.siguienteTurno(finish);
    expect(box.get(firstKey)!.condiciones, isEmpty);
    expect(box.get(secondKey)!.condiciones, {'Poisoned': 2});

    await box.close();
    box = await Hive.openBox<Jugador>('combatants');
    expect(box.get(firstKey)!.condiciones, isEmpty);
    expect(box.get(secondKey)!.condiciones, {'Poisoned': 2});
    combat.dispose();
    players.dispose();
  });

  test('failed or concurrent updates do not advance the turn', () async {
    await box.add(combatant('First', 10, {'Prone': 1}));
    final combat = CombateNotifier()..iniciarCombate(box.values.toList());
    await expectLater(
      combat.siguienteTurno((_) async => throw StateError('write failed')),
      throwsStateError,
    );
    expect(combat.state.turnoActual, 0);
    expect(combat.state.avanzando, isFalse);
    final pending = Completer<void>();
    final first = combat.siguienteTurno((_) => pending.future);
    await combat.siguienteTurno((_) async => fail('duplicate update'));
    pending.complete();
    await first;
    expect(combat.state.avanzando, isFalse);
    combat.dispose();
  });

  test('old Hive records without conditions remain readable', () async {
    Hive.registerAdapter(LegacyJugadorAdapter(), override: true);
    await box.add(combatant('Old', 0, {}));
    await box.close();
    Hive.registerAdapter(JugadorAdapter(), override: true);
    box = await Hive.openBox<Jugador>('combatants');
    expect(box.getAt(0)!.condiciones, isEmpty);
    expect(box.getAt(0)!.monsterData, isNull);
  });

  test('HP adjustments use the combatant key and persist within bounds',
      () async {
    await box.add(combatant('Same name', 20, {}));
    await box.add(combatant('Same name', 10, {'Prone': 1}));
    final firstKey = box.keyAt(0);
    final secondKey = box.keyAt(1);
    final players = JugadoresNotifier(box);
    await players.ajustarHp(secondKey, -20);
    expect(box.get(firstKey)!.hp, 10);
    expect(box.get(secondKey)!.hp, 0);
    expect(box.get(secondKey)!.died, isTrue);
    await players.ajustarHp(secondKey, 20);
    await expectLater(players.ajustarHp(999, -1), throwsStateError);
    await box.close();
    box = await Hive.openBox<Jugador>('combatants');
    expect(box.get(secondKey)!.hp, 10);
    expect(box.get(secondKey)!.died, isFalse);
    expect(box.get(secondKey)!.condiciones, {'Prone': 1});
    players.dispose();
  });

  test('ending a campaign combat does not modify the global roster', () async {
    final global = await Hive.openBox<Jugador>('jugadores');
    await global.add(combatant('Global', 0, {}));
    await box.add(combatant('Campaign enemy', 10, {'Prone': 1}));
    final notifier = JugadoresNotifier(box);
    notifier.guardarYReiniciarAcciones();
    notifier.eliminarEnemigos();
    await box.flush();
    expect(box.isEmpty, isTrue);
    expect(global.values.single.nombre, 'Global');
    notifier.dispose();
  });

  test('PF2 XP uses the combat participants and survives storage', () async {
    for (var index = 0; index < 4; index++) {
      await box.add(combatant('Hero $index', 10, {})
          .copyWith(esEnemigo: false, nivel: 5));
    }
    await box.add(combatant('Defeated 1', 10, {}).copyWith(hp: 0, nivel: 5));
    await box.add(combatant('Defeated 2', 10, {}).copyWith(hp: 0, nivel: 5));
    await box.add(combatant('Not in combat', 10, {}).copyWith(nivel: 15));
    final included = {box.keyAt(4), box.keyAt(5)};
    final notifier = JugadoresNotifier(box);
    notifier.calcularYAcumularXpOficial(
      sistema: SistemaJuego.pathfinder2e,
      participantes: included,
    );
    await box.flush();
    await box.close();
    box = await Hive.openBox<Jugador>('combatants');
    expect(box.values.where((j) => !j.esEnemigo).map((j) => j.gainedxp),
        everyElement(80));
    notifier.dispose();
  });

  test('manual XP rejects negative awards without changing the party',
      () async {
    await box.add(combatant('Hero', 10, {}).copyWith(esEnemigo: false));
    final notifier = JugadoresNotifier(box);
    expect(
      () => notifier.calcularYAcumularXpOficial(
        sistema: SistemaJuego.pathfinder2e,
        xpManualPorJugador: -1,
      ),
      throwsArgumentError,
    );
    expect(box.getAt(0)!.gainedxp, 0);
    notifier.dispose();
  });

  test('manual XP is added once per player and persists', () async {
    await box.add(combatant('Hero', 10, {})
        .copyWith(esEnemigo: false, nivel: 1, gainedxp: 3));
    await box
        .add(combatant('Hero 2', 10, {}).copyWith(esEnemigo: false, nivel: 2));
    await box.add(combatant('Enemy', 10, {}));
    final notifier = JugadoresNotifier(box);
    notifier.calcularYAcumularXpOficial(
      sistema: SistemaJuego.pathfinder2e,
      xpManualPorJugador: 42,
    );
    await box.flush();
    await box.close();
    box = await Hive.openBox<Jugador>('combatants');
    expect(box.getAt(0)!.gainedxp, 45);
    expect(box.getAt(1)!.gainedxp, 42);
    expect(box.getAt(2)!.gainedxp, 0);
    notifier.dispose();
  });
}
