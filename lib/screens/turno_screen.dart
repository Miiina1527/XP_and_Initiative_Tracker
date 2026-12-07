import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'package:easy_localization/easy_localization.dart';

import '../models/jugador.dart';
import '../providers/jugadores_provider.dart';
import '../providers/combate_provider.dart';
import '../utils/calculoxp.dart';
import '../widgets/conditions_editor.dart';
import '../widgets/combat_hp_controls.dart';
import '../widgets/combat_monster_details.dart';

class TurnoScreen extends ConsumerWidget {
  final int? campaignSlot;
  final SistemaJuego sistema;

  const TurnoScreen({super.key, this.campaignSlot, required this.sistema});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
  final combate = ref.watch(combateProvider);

    final bool hasSlotBox = campaignSlot != null && Hive.isBoxOpen('jugadores_slot_$campaignSlot');
  final jugadoresGlobal = hasSlotBox
    ? ref.watch(jugadoresProviderForSlot(campaignSlot!))
    : ref.watch(jugadoresProvider);
  final jugadoresNotifier = hasSlotBox
    ? ref.read(jugadoresProviderForSlot(campaignSlot!).notifier)
    : ref.read(jugadoresProvider.notifier);

    if (!combate.combateActivo || combate.ordenIniciativa.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text("turn_title".tr())),
        body: Center(child: Text("no_active_combat".tr())),
      );
    }

    final claveActual = combate.clavesIniciativa[combate.turnoActual];
    final idxActual = jugadoresNotifier.box.keys.toList().indexOf(claveActual);
    if (idxActual < 0) {
      return Scaffold(
        appBar: AppBar(title: Text('turn_title'.tr())),
        body: Center(child: Text('${'error'.tr()}: combatant not found')),
      );
    }
    final pjActual = jugadoresGlobal[idxActual];

    final enemigosVivos =
        jugadoresGlobal.where((j) => j.esEnemigo && j.hp > 0);
    if (enemigosVivos.isEmpty && !combate.avanzando) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _terminarCombate(context, ref);
      });
    }

    final int maxHp = pjActual.maxHp;
    final double porcentajeHP =
        maxHp > 0 ? (pjActual.hp / maxHp).clamp(0.0, 1.0) : 0;

    return Scaffold(
      appBar: AppBar(
        title: Text('${"turn_of".tr()} ${pjActual.nombre}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.flag),
            tooltip: "end_combat_tooltip".tr(),
            onPressed: combate.avanzando ? null : () {
              if (_terminarCombate(context, ref)) {
                for (var jugador in jugadoresGlobal) {
                  jugador.accionesClaseAcumuladas += 10;
                }
              }
            },
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF5F0E1), Color(0xFFE0D6C3)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 28,
                          backgroundColor: Colors.redAccent,
                          child:
                              Icon(Icons.shield, color: Colors.white, size: 28),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                pjActual.nombre,
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text("🛡️ AC: ${pjActual.ac}   ⭐ Nivel: ${pjActual.nivel}"),
                              Text("⚡ ${"class_button".tr()}: ${pjActual.accionesClase}   🔥 ${"heroic_button".tr()}: ${pjActual.accionesHeroicas}"),
                              Text("⚔️ ${"damage_dealt".tr()}: ${pjActual.danoHecho}"),
                              if (pjActual.att != null && pjActual.att!.isNotEmpty)
                                Text('${"attack".tr()}: ${pjActual.att}'),
                              if (pjActual.movs != null && pjActual.movs!.isNotEmpty)
                                Text('${"moves".tr()}: ${pjActual.movs}'),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text("❤️ HP: ${pjActual.hp} / $maxHp"),
                    if (pjActual.esEnemigo)
                      CombatHpControls(
                        key: ValueKey('hp_$claveActual'),
                        enabled: !combate.avanzando,
                        onAdjust: (delta) =>
                            ref.read(combateProvider.notifier).guardarDuranteTurno(
                              () => jugadoresNotifier.ajustarHp(claveActual, delta),
                            ),
                      ),
                    if (pjActual.esEnemigo)
                      CombatMonsterDetails(jugador: pjActual),
                    ConditionsEditor(
                      key: ValueKey(claveActual),
                      conditions: pjActual.condiciones,
                      enabled: !combate.avanzando,
                      onChanged: (conditions) =>
                          ref.read(combateProvider.notifier).guardarDuranteTurno(
                            () => jugadoresNotifier.actualizarCondiciones(claveActual, conditions),
                          ),
                    ),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: porcentajeHP,
                        minHeight: 14,
                        backgroundColor: Colors.grey[300],
                        valueColor: AlwaysStoppedAnimation<Color>(
                          porcentajeHP > 0.5
                              ? Colors.green
                              : (porcentajeHP > 0.25
                                  ? Colors.orange
                                  : Colors.red),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                if (!pjActual.esEnemigo) ...[
                  ElevatedButton.icon(
                      onPressed: () {
                        jugadoresNotifier.actualizarJugador(
                          idxActual,
                          pjActual.copyWith(accionesClase: pjActual.accionesClase + 1),
                        );
                      },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                    ),
                    icon: const Icon(Icons.bolt),
                    label: Text("class_action".tr()),
                  ),
                  ElevatedButton.icon(
                    onPressed: () {
                      jugadoresNotifier.actualizarJugador(
                        idxActual,
                        pjActual.copyWith(accionesHeroicas: pjActual.accionesHeroicas + 1),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amber,
                    ),
                    icon: const Icon(Icons.star),
                    label: Text("heroic_action".tr()),
                  ),
                ],
                ElevatedButton.icon(
                  onPressed: () =>
                      _dialogoDanioEnemigo(context, ref, pjActual, idxActual),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                  ),
                  icon: const Icon(Icons.local_fire_department),
                  label: Text("deal_damage".tr()),
                ),
                ElevatedButton.icon(
                  onPressed: () =>
                      _dialogoCurar(context, ref, pjActual, idxActual),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green[700],
                  ),
                  icon: const Icon(Icons.healing),
                  label: Text("heal".tr()),
                ),
                ElevatedButton.icon(
                  onPressed: () => _dialogoAtaqueOportunidad(
                      context, ref, pjActual, idxActual),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                  ),
                  icon: const Icon(Icons.flash_on),
                  label: Text("opportunity_attack".tr()),
                ),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
                onPressed: combate.avanzando ? null : () async {
                  final quedanEnemigos = jugadoresGlobal.any((j) => j.esEnemigo && j.hp > 0);

                  if (!quedanEnemigos) {
                    _terminarCombate(context, ref);
                    return;
                  }
                  try {
                    await ref.read(combateProvider.notifier).siguienteTurno((key) async {
                      final jugador = jugadoresNotifier.box.get(key);
                      if (jugador == null) {
                        throw StateError('Combatant no longer exists in this campaign.');
                      }
                      if (jugador.condiciones.isNotEmpty) {
                        await jugadoresNotifier.actualizarCondiciones(
                          key, jugador.condicionesTrasTurno());
                      }
                    });
                  } catch (error, stack) {
                    debugPrint('Failed to advance turn: $error\n$stack');
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('${'error'.tr()}: $error')),
                      );
                    }
                  }
                },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              icon: const Icon(Icons.navigate_next),
              label: Text(
                "next_turn_button".tr(),
                style: const TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
        ),
      ),
    );
  }

  bool _terminarCombate(BuildContext context, WidgetRef ref, {int? xpManual}) {
    final bool hasSlotBox = campaignSlot != null && Hive.isBoxOpen('jugadores_slot_$campaignSlot');
    final jugadoresNotifier = hasSlotBox
        ? ref.read(jugadoresProviderForSlot(campaignSlot!).notifier)
        : ref.read(jugadoresProvider.notifier);
    try {
      jugadoresNotifier.calcularYAcumularXpOficial(
        sistema: sistema,
        participantes: ref.read(combateProvider).clavesIniciativa.toSet(),
        xpManualPorJugador: xpManual,
      );
    } on StateError catch (error) {
      debugPrint('Failed to calculate encounter XP: $error');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            (sistema == SistemaJuego.pathfinder2e
                ? 'xp_unavailable'
                : 'dnd_xp_unavailable').tr(),
          ),
          action: SnackBarAction(
            label: 'xp_manual_action'.tr(),
            onPressed: () => _pedirXpManual(context, ref),
          ),
        ),
      );
      return false;
    }

    jugadoresNotifier.guardarYReiniciarAcciones();
    jugadoresNotifier.eliminarEnemigos();
    ref.read(combateProvider.notifier).terminarCombate();
    Navigator.pop(context);
    return true;
  }

  Future<void> _pedirXpManual(BuildContext context, WidgetRef ref) async {
    final formKey = GlobalKey<FormState>();
    var input = '';
    final xp = await showDialog<int>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('xp_manual_action'.tr()),
        content: Form(
          key: formKey,
          child: TextFormField(
            autofocus: true,
            keyboardType: TextInputType.number,
            onChanged: (value) => input = value,
            decoration: InputDecoration(labelText: 'xp_manual_per_player'.tr()),
            validator: (value) {
              final parsed = int.tryParse(value?.trim() ?? '');
              return parsed == null || parsed < 0 ? 'invalid_value'.tr() : null;
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text('cancel'.tr()),
          ),
          TextButton(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                Navigator.pop(dialogContext, int.parse(input.trim()));
              }
            },
            child: Text('apply'.tr()),
          ),
        ],
      ),
    );
    if (xp != null && context.mounted && ref.read(combateProvider).combateActivo) {
      _terminarCombate(context, ref, xpManual: xp);
    }
  }

  void _dialogoDanioEnemigo(
      BuildContext context, WidgetRef ref, Jugador atacante, int idxAtacante) {
    final bool hasSlotBox = campaignSlot != null && Hive.isBoxOpen('jugadores_slot_$campaignSlot');
    final jugadores = hasSlotBox
        ? ref.read(jugadoresProviderForSlot(campaignSlot!))
        : ref.read(jugadoresProvider);
    _abrirDialogoHP(context, ref, jugadores, atacante, idxAtacante,
        esCuracion: false);
  }

  void _dialogoCurar(
      BuildContext context, WidgetRef ref, Jugador curador, int idxCurador) {
    final bool hasSlotBox = campaignSlot != null && Hive.isBoxOpen('jugadores_slot_$campaignSlot');
    final jugadores = hasSlotBox
        ? ref.read(jugadoresProviderForSlot(campaignSlot!))
        : ref.read(jugadoresProvider);
    _abrirDialogoHP(context, ref, jugadores, curador, idxCurador,
        esCuracion: true);
  }

  void _dialogoAtaqueOportunidad(
      BuildContext context, WidgetRef ref, Jugador objetivo, int idxObjetivo) {
    final bool hasSlotBox = campaignSlot != null && Hive.isBoxOpen('jugadores_slot_$campaignSlot');
    final jugadores = hasSlotBox
        ? ref.read(jugadoresProviderForSlot(campaignSlot!))
        : ref.read(jugadoresProvider);
    final posiblesAtacantes = jugadores.where((j) => j.nombre != objetivo.nombre).toList();

    int? idxAtacante =
        posiblesAtacantes.isNotEmpty ? jugadores.indexOf(posiblesAtacantes[0]) : null;
    final cantidadCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (_) {
        return StatefulBuilder(
          builder: (context, setState) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            title: Row(
              children: [
                const Icon(Icons.flash_on, color: Colors.purple),
                const SizedBox(width: 8),
                Text("opportunity_attack".tr()),
              ],
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButton<int>(
                  value: idxAtacante,
                  isExpanded: true,
                  items: posiblesAtacantes.map((jugador) {
                    final idx = jugadores.indexOf(jugador);
                    return DropdownMenuItem<int>(
                      value: idx,
                      child: Text(jugador.nombre),
                    );
                  }).toList(),
                  onChanged: (v) {
                    if (v != null) setState(() => idxAtacante = v);
                  },
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: cantidadCtrl,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "attack_damage".tr(),
                    border: const OutlineInputBorder(),
                  ),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text("cancel".tr()),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                ),
                onPressed: () {
                  final cantidad = int.tryParse(cantidadCtrl.text) ?? 0;
                  if (idxAtacante == null) return;

                  final atacante = jugadores[idxAtacante!];

                  final bool hasSlotBoxLocal = campaignSlot != null && Hive.isBoxOpen('jugadores_slot_$campaignSlot');
                  final jugadoresNotifier = hasSlotBoxLocal
                      ? ref.read(jugadoresProviderForSlot(campaignSlot!).notifier)
                      : ref.read(jugadoresProvider.notifier);

                  jugadoresNotifier.actualizarJugador(
                    idxAtacante!,
                    atacante.copyWith(
                      danoHecho: atacante.danoHecho + cantidad,
                    ),
                  );

                  int nuevoHP = (objetivo.hp - cantidad).clamp(0, objetivo.maxHp);

                  jugadoresNotifier.actualizarJugador(
                    idxObjetivo,
                    objetivo.copyWith(hp: nuevoHP, died: nuevoHP == 0),
                  );

                  Navigator.pop(context);
                },
                child: Text("apply".tr()),
              ),
            ],
          ),
        );
      },
    );
  }

  void _abrirDialogoHP(BuildContext context, WidgetRef ref,
      List<Jugador> jugadores, Jugador actor, int idxActor,
      {required bool esCuracion}) {
    final party = jugadores.where((j) => !j.esEnemigo).toList();
    final enemigos = jugadores.where((j) => j.esEnemigo).toList();

    if (party.isEmpty && enemigos.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("no_players_in_list".tr())),
      );
      return;
    }

    int idxObjetivo = 0;
    final cantidadCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (_) {
        return StatefulBuilder(
          builder: (context, setState) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            title: Row(
              children: [
                Icon(
                  esCuracion ? Icons.healing : Icons.local_fire_department,
                  color: esCuracion ? Colors.green : Colors.red,
                ),
                const SizedBox(width: 8),
                Text(esCuracion ? "heal".tr() : "deal_damage".tr()),
              ],
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButton<int>(
                  value: idxObjetivo,
                  isExpanded: true,
                  items: [
                    DropdownMenuItem<int>(
                      enabled: false,
                      child: Text(
                        "party_members".tr(),
                        style: TextStyle(
                            fontWeight: FontWeight.bold, color: Colors.grey),
                      ),
                    ),
                    ...party.map((jugador) {
                      final idx = jugadores.indexOf(jugador);
                      return DropdownMenuItem<int>(
                        value: idx,
                        child: Text('${jugador.nombre} (HP ${jugador.hp})'),
                      );
                    }),
                    const DropdownMenuItem<int>(
                      enabled: false,
                      child: Text(
                        'Enemigos',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, color: Colors.grey),
                      ),
                    ),
                    ...enemigos.map((jugador) {
                      final idx = jugadores.indexOf(jugador);
                      return DropdownMenuItem<int>(
                        value: idx,
                        child: Text('${jugador.nombre} (HP ${jugador.hp})'),
                      );
                    }),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => idxObjetivo = v);
                  },
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: cantidadCtrl,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: esCuracion
                        ? 'Cantidad de curación'
                        : 'Cantidad de daño',
                    border: const OutlineInputBorder(),
                  ),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text('cancel'.tr()),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: esCuracion ? Colors.green : Colors.redAccent,
                ),
                onPressed: () {
                  final cantidad = int.tryParse(cantidadCtrl.text) ?? 0;
                  final objetivo = jugadores[idxObjetivo];

                  final bool hasSlotBoxLocal = campaignSlot != null && Hive.isBoxOpen('jugadores_slot_$campaignSlot');
                  final jugadoresNotifier = hasSlotBoxLocal
                      ? ref.read(jugadoresProviderForSlot(campaignSlot!).notifier)
                      : ref.read(jugadoresProvider.notifier);

                  if (!esCuracion) {
                    jugadoresNotifier.actualizarJugador(
                      idxActor,
                      actor.copyWith(danoHecho: actor.danoHecho + cantidad),
                    );
                  }

                  int nuevoHP = esCuracion
                      ? (objetivo.hp + cantidad).clamp(0, objetivo.maxHp)
                      : (objetivo.hp - cantidad).clamp(0, objetivo.maxHp);

                  jugadoresNotifier.actualizarJugador(
                    idxObjetivo,
                    objetivo.copyWith(hp: nuevoHP, died: nuevoHP == 0),
                  );

                  Navigator.pop(context);
                },
                child: Text('apply'.tr()),
              ),
            ],
          ),
        );
      },
    );
  }
}