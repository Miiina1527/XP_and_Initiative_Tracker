import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../models/monster.dart';
import '../utils/calculoxp.dart';
import '../utils/pf2_adjustment.dart';
import 'monster_stat_block.dart';

class Pf2MonsterCard extends StatefulWidget {
  const Pf2MonsterCard({
    super.key,
    required this.data,
    required this.partyLevel,
    required this.onAdd,
  });

  final Map<String, dynamic> data;
  final int? partyLevel;
  final void Function(Map<String, dynamic>)? onAdd;

  @override
  State<Pf2MonsterCard> createState() => _Pf2MonsterCardState();
}

class _Pf2MonsterCardState extends State<Pf2MonsterCard>
    with AutomaticKeepAliveClientMixin {
  Pf2Adjustment _adjustment = Pf2Adjustment.normal;

  @override
  bool get wantKeepAlive => true;

  int? _number(Object? value) => value is int ? value : int.tryParse('$value');

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final data = widget.data;
    final name = data['name'] as String;
    final level = _number(data['nivel'] ?? data['level']);
    final hp = _number(data['hp']);
    final ac = _number(data['ac']);
    final weakAllowed = level != null &&
        level >= 1 &&
        (hp == null ||
            hp >
                (level <= 2
                    ? 10
                    : level <= 5
                        ? 15
                        : level <= 20
                            ? 20
                            : 30));
    final adjusted = level == null
        ? null
        : adjustPf2(level: level, hp: hp, ac: ac, adjustment: _adjustment);
    final modifier = adjusted?.modifier ?? 0;
    final sign = modifier > 0 ? '+' : '';
    final note = modifier == 0
        ? null
        : 'pf2_adjustment_note'.tr(args: [
            '$sign$modifier',
            '$sign$modifier',
            '$sign${modifier * 2}',
          ]);
    final rawStats = data['srd'];
    MonsterStats? stats;
    Map<String, dynamic>? adjustedSrd;
    if (rawStats is Map) {
      final map = Map<String, dynamic>.from(rawStats);
      final parsed = MonsterStats.fromMap(map);
      map['saves'] = {
        for (final entry in parsed.saves.entries)
          entry.key: entry.value + modifier,
      };
      stats = MonsterStats.fromMap(map);
      adjustedSrd = map;
    }
    final effective = <String, dynamic>{
      ...data,
      'nivel': adjusted?.level,
      'hp': adjusted?.hp,
      'ac': adjusted?.ac,
      'xp': adjusted == null || widget.partyLevel == null
          ? null
          : xpCriaturaPF2e(adjusted.level, widget.partyLevel!),
    };

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                    child: Text(name.isEmpty ? '?' : name[0].toUpperCase())),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(name,
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold)),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (widget.onAdd == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                            content:
                                Text('action_only_available_from_datos'.tr())),
                      );
                    } else if (adjusted?.hp == null ||
                        adjusted!.hp! < 1 ||
                        adjusted.ac == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('monster_missing_stats'.tr())),
                      );
                    } else {
                      final attack = data['att']?.toString();
                      widget.onAdd!({
                        'nombre': name,
                        'nivelClase1': adjusted.level,
                        'hp': adjusted.hp,
                        'maxHp': adjusted.hp,
                        'ac': adjusted.ac,
                        'iniciativa': data['initiative'] ?? 0,
                        'att': [
                          if (attack != null && attack.isNotEmpty) attack,
                          if (note != null) note
                        ].join('\n'),
                        'movs': data['movs'],
                        'monsterData': {
                          ...effective,
                          'system': 'pf2',
                          'srd': adjustedSrd,
                          'att': [
                            if (attack != null && attack.isNotEmpty) attack,
                            if (note != null) note,
                          ].join('\n'),
                        },
                      });
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                              content: Text(
                                  'monster_added_as_player'.tr(args: [name]))),
                        );
                      }
                    }
                  },
                  child: Text('add_monster'.tr()),
                ),
              ],
            ),
            if (level != null)
              DropdownButton<Pf2Adjustment>(
                value: _adjustment,
                items: [
                  DropdownMenuItem(
                      value: Pf2Adjustment.normal,
                      child: Text('pf2_normal'.tr())),
                  DropdownMenuItem(
                      value: Pf2Adjustment.elite,
                      child: Text('pf2_elite'.tr())),
                  DropdownMenuItem(
                      value: Pf2Adjustment.weak,
                      enabled: weakAllowed,
                      child: Text('pf2_weak'.tr())),
                ],
                onChanged: (value) {
                  if (value != null) setState(() => _adjustment = value);
                },
              ),
            MonsterStatBlock(data: effective, pathfinder: true, stats: stats),
            if (note != null) Text(note),
            if (widget.partyLevel == null) Text('pf2_xp_party_required'.tr()),
            if (widget.partyLevel != null && effective['xp'] == null)
              Text('xp_unavailable'.tr()),
          ],
        ),
      ),
    );
  }
}
