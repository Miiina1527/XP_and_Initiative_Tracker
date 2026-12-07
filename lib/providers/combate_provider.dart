import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/jugador.dart';

class CombateState {
  final List<Jugador> ordenIniciativa;
  final int turnoActual;
  final bool combateActivo;
  final List<dynamic> clavesIniciativa;
  final bool avanzando;

  CombateState({
    this.ordenIniciativa = const [],
    this.turnoActual = 0,
    this.combateActivo = false,
    this.clavesIniciativa = const [],
    this.avanzando = false,
  });

  CombateState copiarCon({
    List<Jugador>? ordenIniciativa,
    int? turnoActual,
    bool? combateActivo,
    List<dynamic>? clavesIniciativa,
    bool? avanzando,
  }) {
    return CombateState(
      ordenIniciativa: ordenIniciativa ?? this.ordenIniciativa,
      turnoActual: turnoActual ?? this.turnoActual,
      combateActivo: combateActivo ?? this.combateActivo,
      clavesIniciativa: clavesIniciativa ?? this.clavesIniciativa,
      avanzando: avanzando ?? this.avanzando,
    );
  }
}

class CombateNotifier extends StateNotifier<CombateState> {
  CombateNotifier() : super(CombateState());

  /// Inicia el combate con la lista de jugadores
  void iniciarCombate(List<Jugador> jugadores) {
    if (state.combateActivo) {
      throw Exception(
          'Ya hay un combate activo. Termina el combate actual antes de iniciar uno nuevo.');
    }

    final ordenIniciativa = jugadores.where((j) => j.hp > 0).toList()
      ..sort((a, b) => b.iniciativa.compareTo(a.iniciativa));

    final claves = ordenIniciativa.map((jugador) => jugador.key).toList();
    if (claves.any((key) => key == null)) {
      throw StateError('Combatants must be saved before starting combat.');
    }
    state = CombateState(
      combateActivo: true,
      ordenIniciativa: ordenIniciativa,
      clavesIniciativa: claves,
      turnoActual: 0,
    );
  }

  Future<void> siguienteTurno(
      Future<void> Function(dynamic clave) finalizarTurno) async {
    if (state.ordenIniciativa.isEmpty || state.avanzando) return;
    final clave = state.clavesIniciativa[state.turnoActual];
    state = state.copiarCon(avanzando: true);
    try {
      await finalizarTurno(clave);
      if (state.combateActivo) {
        final siguiente =
            (state.turnoActual + 1) % state.ordenIniciativa.length;
        state = state.copiarCon(turnoActual: siguiente);
      }
    } finally {
      state = state.copiarCon(avanzando: false);
    }
  }

  Future<void> guardarDuranteTurno(Future<void> Function() guardar) async {
    if (state.avanzando) {
      throw StateError('A combat update is already in progress.');
    }
    state = state.copiarCon(avanzando: true);
    try {
      await guardar();
    } finally {
      state = state.copiarCon(avanzando: false);
    }
  }

  void terminarCombate() {
    state = CombateState(
      combateActivo: false,
      ordenIniciativa: [],
      turnoActual: 0,
    );
  }

  bool enemigosDerrotados() {
    return state.ordenIniciativa
        .where((j) => j.esEnemigo)
        .every((j) => j.hp <= 0);
  }

  void actualizarOrdenIniciativa(List<dynamic> nuevaOrden) {
    final orden = nuevaOrden.cast<Jugador>();
    final claves = orden.map((jugador) => jugador.key).toList();
    if (claves.any((key) => key == null)) {
      throw StateError('Combatants must be saved before updating initiative.');
    }
    state = state.copiarCon(ordenIniciativa: orden, clavesIniciativa: claves);
  }
}

final combateProvider =
    StateNotifierProvider<CombateNotifier, CombateState>((ref) {
  return CombateNotifier();
});
