import 'package:flutter_test/flutter_test.dart';
import 'package:xp_and_initiative_tracker/models/jugador.dart';
import 'package:xp_and_initiative_tracker/utils/calculoxp.dart';

Jugador character(int level, {bool enemy = false, int hp = 10}) => Jugador(
      nombre: enemy ? 'Enemy' : 'Player',
      hp: hp,
      maxHp: 10,
      ac: 10,
      nivel: level,
      esEnemigo: enemy,
    );

void main() {
  test('PF2 creature XP uses relative levels and reports unsupported values',
      () {
    expect(
      [
        for (var difference = -4; difference <= 4; difference++)
          xpCriaturaPF2e(5 + difference, 5)
      ],
      [10, 15, 20, 30, 40, 60, 80, 120, 160],
    );
    expect(xpCriaturaPF2e(0, 5), isNull);
    expect(xpCriaturaPF2e(10, 5), isNull);
  });

  test('PF2 awards encounter XP to each PC, including defeated opponents', () {
    final party = List.generate(4, (_) => character(5));
    final combatants = [
      ...party,
      character(5, enemy: true, hp: 0),
      character(5, enemy: true, hp: 0),
    ];
    expect(
      calcularXPOficial(jugadores: combatants, sistema: SistemaXP.pathfinder2e),
      80,
    );
    expect(
      calcularXPOficial(
        jugadores: [...party, character(5, enemy: true, hp: 0)],
        sistema: SistemaXP.pathfinder2e,
      ),
      0,
    );
  });

  test('PF2 difficulty adjusts budgets for party size without adjusting XP',
      () {
    final combatants = [
      character(5),
      character(5),
      character(5, enemy: true),
    ];
    expect(
      calcularDificultadEncuentro(
        jugadores: combatants,
        sistema: SistemaXP.pathfinder2e,
      ),
      'moderado',
    );
    expect(
      calcularXPOficial(jugadores: combatants, sistema: SistemaXP.pathfinder2e),
      40,
    );
  });

  test('PF2 refuses ambiguous party levels and outside-table creature levels',
      () {
    for (final players in [
      [character(5), character(6), character(5, enemy: true)],
      [character(5), character(10, enemy: true)],
    ]) {
      expect(
        calcularDificultadEncuentro(
          jugadores: players,
          sistema: SistemaXP.pathfinder2e,
        ),
        'unknown',
      );
      expect(
        () => calcularXPOficial(
            jugadores: players, sistema: SistemaXP.pathfinder2e),
        throwsStateError,
      );
    }
  });
}
