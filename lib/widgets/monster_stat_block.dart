import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../models/monster.dart';

class MonsterStatBlock extends StatelessWidget {
  const MonsterStatBlock({
    super.key,
    required this.data,
    required this.pathfinder,
    this.stats,
  });

  final Map<String, dynamic> data;
  final bool pathfinder;
  final MonsterStats? stats;

  @override
  Widget build(BuildContext context) {
    final details = stats;
    final type = data['type']?.toString();
    final colors = Theme.of(context).colorScheme;
    final traits = [
      if (details?.rarity != null) (details!.rarity!, colors.tertiaryContainer),
      if (details?.size != null) (details!.size!, colors.secondaryContainer),
      if (pathfinder && type != null && type.isNotEmpty)
        (type, colors.primaryContainer),
      for (final trait in details?.traits ?? const <String>[])
        (trait, colors.surfaceContainerHighest),
    ];
    final level = (pathfinder ? null : details?.challengeRating) ??
        data['challenge_rating'] ??
        data['nivel'] ??
        data['level'];
    final abilities = details?.abilityScores ?? const <String, int>{};
    final saves = details?.saves ?? const <String, int>{};

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!pathfinder && type != null) Text('${'type'.tr()}: $type'),
        if (traits.isNotEmpty)
          Wrap(
            spacing: 4,
            children: [
              for (final trait in traits)
                Chip(
                  label: Text(trait.$1),
                  backgroundColor: trait.$2,
                  visualDensity: VisualDensity.compact,
                ),
            ],
          ),
        Wrap(
          spacing: 12,
          runSpacing: 4,
          children: [
            Text('${pathfinder ? 'level'.tr() : 'CR'}: ${level ?? '-'}'),
            Text('XP: ${data['xp'] ?? '-'}'),
            Text('AC: ${data['ac'] ?? '-'}'),
            Text('HP: ${data['hp'] ?? '-'}'),
            if (!pathfinder)
              Text('${'monster_speed'.tr()}: ${details?.speed ?? '-'}'),
            if (pathfinder)
              for (final save in ['fort', 'ref', 'will'])
                Text('${save.toUpperCase()}: ${saves[save] ?? '-'}'),
            if (pathfinder && details?.perception != null)
              Text(
                  '${'monster_perception'.tr()}: ${_signed(details!.perception!)}'),
            if (!pathfinder && (details?.saves.isNotEmpty ?? false))
              Wrap(
                spacing: 12,
                children: [
                  Text(
                    '${'monster_saving_throws'.tr()}: '
                    '${details!.saves.entries.map((entry) => '${entry.key} ${_signed(entry.value)}').join(', ')}',
                  ),
                ],
              ),
            Text('${'initiative'.tr()}: ${data['initiative'] ?? '-'}'),
          ],
        ),
        if (!pathfinder)
          Wrap(
            spacing: 12,
            children: [
              for (final ability in [
                'strength',
                'dexterity',
                'constitution',
                'intelligence',
                'wisdom',
                'charisma'
              ])
                Text(_ability(ability, abilities[ability])),
              if (details?.passivePerception != null)
                Text(
                    '${'monster_passive_perception'.tr()}: ${details!.passivePerception}'),
            ],
          ),
        if (details?.skills.isNotEmpty ?? false)
          Wrap(
            spacing: 12,
            children: [
              for (final skill in details!.skills.entries)
                Text('${skill.key}: ${_signed(skill.value)}'),
            ],
          ),
        if (details?.senses != null)
          Text('${'monster_senses'.tr()}: ${details!.senses}'),
        if (details?.languages != null)
          Text('${'monster_languages'.tr()}: ${details!.languages}'),
        for (final group in [
          (
            'monster_damage_vulnerabilities',
            details?.damageVulnerabilities ?? const <String>[]
          ),
          ('monster_immunities', details?.immunities ?? const <String>[]),
          (
            'monster_condition_immunities',
            details?.conditionImmunities ?? const <String>[]
          ),
          ('monster_weaknesses', details?.weaknesses ?? const <String>[]),
          ('monster_resistances', details?.resistances ?? const <String>[]),
        ])
          if (group.$2.isNotEmpty)
            Wrap(
              spacing: 4,
              children: [
                for (final value in group.$2)
                  Chip(label: Text('${group.$1.tr()}: $value')),
              ],
            ),
        _ActionSection(
            label: 'monster_features',
            actions: details?.features ?? const [],
            pathfinder: pathfinder),
        _ActionSection(
          label: 'actions',
          actions: details?.actions ?? const [],
          legacyText: data['att']?.toString(),
          pathfinder: pathfinder,
        ),
        _ActionSection(
            label: 'monster_bonus_actions',
            actions: details?.bonusActions ?? const [],
            pathfinder: pathfinder),
        _ActionSection(
            label: 'monster_reactions',
            actions: details?.reactions ?? const [],
            pathfinder: pathfinder),
        _ActionSection(
            label: 'monster_legendary_actions',
            actions: details?.legendaryActions ?? const [],
            pathfinder: pathfinder),
        if (data['movs'] != null &&
            data['movs'].toString().isNotEmpty &&
            (pathfinder || !(details?.hasLegacyDetails ?? false)))
          Text('${'moves'.tr()}: ${data['movs']}'),
        for (final entry in data.entries)
          if (!const {
            'name',
            'type',
            'nivel',
            'level',
            'challenge_rating',
            'hp',
            'ac',
            'initiative',
            'xp',
            'att',
            'movs',
            'srd',
            'system',
          }.contains(entry.key))
            Text('${entry.key}: ${entry.value}'),
      ],
    );
  }

  String _ability(String name, int? score) {
    if (score == null) return '${name.tr()}: -';
    final modifier = ((score - 10) / 2).floor();
    return '${name.tr()}: $score (${_signed(modifier)})';
  }

  String _signed(int value) => '${value >= 0 ? '+' : ''}$value';
}

class _ActionSection extends StatelessWidget {
  const _ActionSection({
    required this.label,
    required this.actions,
    required this.pathfinder,
    this.legacyText,
  });

  final String label;
  final List<MonsterAction> actions;
  final bool pathfinder;
  final String? legacyText;

  @override
  Widget build(BuildContext context) {
    if (actions.isEmpty && (legacyText == null || legacyText!.isEmpty)) {
      return const SizedBox.shrink();
    }
    return ExpansionTile(
      tilePadding: EdgeInsets.zero,
      title: Text(label.tr()),
      children: [
        if (legacyText != null && legacyText!.isNotEmpty)
          ListTile(contentPadding: EdgeInsets.zero, title: Text(legacyText!)),
        for (final action in actions)
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text('${_cost(action.cost)}${action.name}'),
            subtitle: Text(action.description),
          ),
      ],
    );
  }

  String _cost(String? cost) {
    if (cost == null || cost.isEmpty) return '';
    if (!pathfinder) return '$cost ';
    return '${switch (cost) {
      '1' => '◆',
      '2' => '◆◆',
      '3' => '◆◆◆',
      'reaction' => '↺',
      'free' => '◇',
      _ => cost,
    }} ';
  }
}
