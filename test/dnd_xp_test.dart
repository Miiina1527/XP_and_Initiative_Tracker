import 'package:flutter_test/flutter_test.dart';
import 'package:xp_and_initiative_tracker/models/jugador.dart';
import 'package:xp_and_initiative_tracker/utils/calculoxp.dart';

Jugador player() => Jugador(
      nombre: 'Hero',
      hp: 10,
      maxHp: 10,
      ac: 10,
      nivel: 1,
      esEnemigo: false,
    );

Jugador enemy({required int xp, required double cr, int hp = 10}) => Jugador(
      nombre: 'Enemy',
      hp: hp,
      maxHp: 10,
      ac: 10,
      nivel: cr.toInt(),
      esEnemigo: true,
      monsterData: {'nivel': cr, 'xp': xp},
    );

void main() {
  test('2014 XP uses original fractional CR and does not multiply awards', () {
    final combatants = [
      ...List.generate(4, (_) => player()),
      enemy(xp: 50, cr: 0.25, hp: 0),
      enemy(xp: 50, cr: 0.25, hp: 0),
    ];
    expect(obtenerCRDouble(combatants[4]), 0.25);
    expect(calcularXPDnD5e(jugadores: combatants, sistema: SistemaJuego.dnd5e),
        25);
  });

  test('2014 difficulty accounts for monster count and party size', () {
    final combatants = [
      ...List.generate(4, (_) => player()),
      ...List.generate(7, (_) => enemy(xp: 20, cr: 0.125)),
    ];
    expect(
      calcularDificultadDnD5e(
          jugadores: combatants, sistema: SistemaJuego.dnd5e),
      'hard',
    );
    final largeParty = [
      ...List.generate(6, (_) => player()),
      enemy(xp: 200, cr: 1),
    ];
    expect(
      calcularDificultadDnD5e(
          jugadores: largeParty, sistema: SistemaJuego.dnd5e),
      'trivial',
    );
  });

  test('unknown CR 0 XP is reported instead of guessing', () {
    final monster = enemy(xp: 10, cr: 0).copyWith(monsterData: {});
    final combatants = [player(), monster];
    expect(
      calcularDificultadDnD5e(
          jugadores: combatants, sistema: SistemaJuego.dnd5e),
      'unknown',
    );
    expect(
      () => calcularXPDnD5e(jugadores: combatants, sistema: SistemaJuego.dnd5e),
      throwsStateError,
    );
  });

  test('known zero XP is distinct from unknown CR 0 XP', () {
    final combatants = [player(), enemy(xp: 0, cr: 0)];
    expect(
      calcularXPDnD5e(jugadores: combatants, sistema: SistemaJuego.dnd5e),
      0,
    );
    expect(
      calcularDificultadDnD5e(
          jugadores: combatants, sistema: SistemaJuego.dnd5e),
      'trivial',
    );
  });

  test('2024 retains its previous integer-level calculation', () {
    final combatants = [player(), enemy(xp: 50, cr: 0.25)];
    expect(
      calcularXPDnD5e(jugadores: combatants, sistema: SistemaJuego.dnd5e2024),
      10,
    );
  });
}
