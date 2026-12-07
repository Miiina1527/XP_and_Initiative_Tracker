import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../models/jugador.dart';
import '../models/monster.dart';
import 'monster_stat_block.dart';

class CombatMonsterDetails extends StatelessWidget {
  const CombatMonsterDetails({super.key, required this.jugador});

  final Jugador jugador;

  @override
  Widget build(BuildContext context) {
    final stored = jugador.monsterData;
    if (stored == null) return const SizedBox.shrink();
    final pathfinder = stored['system'] != 'dnd5e';
    return ExpansionTile(
      tilePadding: EdgeInsets.zero,
      title: Text('monster_details'.tr()),
      children: [
        MonsterStatBlock(
          data: {
            ...stored,
            'hp': jugador.hp,
            'ac': jugador.ac,
            'att': jugador.att,
            'movs': jugador.movs,
          },
          pathfinder: pathfinder,
          stats: pathfinder
              ? stored['srd'] is Map
                  ? MonsterStats.fromMap(stored['srd'] as Map)
                  : null
              : MonsterStats.fromLegacyDnd(stored),
        ),
      ],
    );
  }
}
