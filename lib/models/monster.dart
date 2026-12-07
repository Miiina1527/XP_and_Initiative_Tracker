import 'package:hive/hive.dart';

part 'monster.g.dart';

@HiveType(typeId: 1)
class Monster extends HiveObject {
  @HiveField(0)
  String name;

  @HiveField(1)
  int hp;

  @HiveField(2)
  int ac;

  @HiveField(3)
  int nivel;

  @HiveField(4)
  int xp;

  @HiveField(5)
  int initiative;

  @HiveField(6)
  String? att;

  @HiveField(7)
  String? movs;

  @HiveField(8)
  String type;

  @HiveField(9)
  Map<String, dynamic>? srd;

  MonsterStats? get stats => srd == null ? null : MonsterStats.fromMap(srd!);

  Monster({
    required this.name,
    required this.hp,
    required this.ac,
    required this.nivel,
    required this.xp,
    required this.initiative,
    this.att,
    this.movs,
    required this.type,
    this.srd,
  });

  Monster copyWith({
    String? name,
    int? hp,
    int? ac,
    int? nivel,
    int? xp,
    int? initiative,
    String? att,
    String? movs,
    String? type,
    Map<String, dynamic>? srd,
  }) {
    return Monster(
      name: name ?? this.name,
      hp: hp ?? this.hp,
      ac: ac ?? this.ac,
      nivel: nivel ?? this.nivel,
      xp: xp ?? this.xp,
      initiative: initiative ?? this.initiative,
      att: att ?? this.att,
      movs: movs ?? this.movs,
      type: type ?? this.type,
      srd: srd ?? this.srd,
    );
  }
}

class MonsterAction {
  const MonsterAction({
    required this.name,
    required this.description,
    this.cost,
  });

  final String name;
  final String description;
  final String? cost;

  Map<String, dynamic> toMap() => {
        'name': name,
        'description': description,
        if (cost != null) 'cost': cost,
      };

  factory MonsterAction.fromMap(Map<dynamic, dynamic> map) => MonsterAction(
        name: map['name'] as String,
        description: map['description'] as String,
        cost: map['cost'] as String?,
      );
}

class MonsterStats {
  const MonsterStats({
    this.challengeRating,
    this.speed,
    this.rarity,
    this.size,
    this.traits = const [],
    this.abilityScores = const {},
    this.saves = const {},
    this.immunities = const [],
    this.damageVulnerabilities = const [],
    this.conditionImmunities = const [],
    this.weaknesses = const [],
    this.resistances = const [],
    this.skills = const {},
    this.perception,
    this.passivePerception,
    this.senses,
    this.languages,
    this.features = const [],
    this.actions = const [],
    this.bonusActions = const [],
    this.reactions = const [],
    this.legendaryActions = const [],
  });

  final String? challengeRating;
  final String? speed;
  final String? rarity;
  final String? size;
  final List<String> traits;
  final Map<String, int> abilityScores;
  final Map<String, int> saves;
  final List<String> immunities;
  final List<String> damageVulnerabilities;
  final List<String> conditionImmunities;
  final List<String> weaknesses;
  final List<String> resistances;
  final Map<String, int> skills;
  final int? perception;
  final int? passivePerception;
  final String? senses;
  final String? languages;
  final List<MonsterAction> features;
  final List<MonsterAction> actions;
  final List<MonsterAction> bonusActions;
  final List<MonsterAction> reactions;
  final List<MonsterAction> legendaryActions;

  Map<String, dynamic> toMap() => {
        if (challengeRating != null) 'challengeRating': challengeRating,
        if (speed != null) 'speed': speed,
        if (rarity != null) 'rarity': rarity,
        if (size != null) 'size': size,
        'traits': traits,
        'abilityScores': abilityScores,
        'saves': saves,
        'immunities': immunities,
        'damageVulnerabilities': damageVulnerabilities,
        'conditionImmunities': conditionImmunities,
        'weaknesses': weaknesses,
        'resistances': resistances,
        'skills': skills,
        if (perception != null) 'perception': perception,
        if (passivePerception != null) 'passivePerception': passivePerception,
        if (senses != null) 'senses': senses,
        if (languages != null) 'languages': languages,
        'features': features.map((action) => action.toMap()).toList(),
        'actions': actions.map((action) => action.toMap()).toList(),
        'bonusActions': bonusActions.map((action) => action.toMap()).toList(),
        'reactions': reactions.map((action) => action.toMap()).toList(),
        'legendaryActions':
            legendaryActions.map((action) => action.toMap()).toList(),
      };

  factory MonsterStats.fromMap(Map<dynamic, dynamic> map) {
    List<String> strings(String key) =>
        (map[key] as List?)?.cast<String>().toList() ?? [];
    Map<String, int> numbers(String key) =>
        map[key] == null ? {} : Map<String, int>.from(map[key] as Map);
    List<MonsterAction> actions(String key) =>
        (map[key] as List?)
            ?.map((value) => MonsterAction.fromMap(value as Map))
            .toList() ??
        [];

    return MonsterStats(
      challengeRating: map['challengeRating'] as String?,
      speed: map['speed'] as String?,
      rarity: map['rarity'] as String?,
      size: map['size'] as String?,
      traits: strings('traits'),
      abilityScores: numbers('abilityScores'),
      saves: numbers('saves'),
      immunities: strings('immunities'),
      damageVulnerabilities: strings('damageVulnerabilities'),
      conditionImmunities: strings('conditionImmunities'),
      weaknesses: strings('weaknesses'),
      resistances: strings('resistances'),
      skills: numbers('skills'),
      perception: map['perception'] as int?,
      passivePerception: map['passivePerception'] as int?,
      senses: map['senses'] as String?,
      languages: map['languages'] as String?,
      features: actions('features'),
      actions: actions('actions'),
      bonusActions: actions('bonusActions'),
      reactions: actions('reactions'),
      legendaryActions: actions('legendaryActions'),
    );
  }

  factory MonsterStats.fromLegacyDnd(Map<String, dynamic> data) {
    final rawStats = data['srd'];
    final base =
        rawStats is Map ? MonsterStats.fromMap(rawStats) : const MonsterStats();
    final values = base.toMap();
    final sections = <String, String>{};
    final legacy = data['movs']?.toString() ?? '';
    final markers = RegExp(
      r'(?:^|;\s*)(Traits|Languages|Senses|Skills|Saving Throws|'
      r'Damage Vulnerabilities|Damage Resistances|Damage Immunities|'
      r'Condition Immunities|Actions|Bonus Actions|Reactions|'
      r'Legendary Actions):\s*',
    ).allMatches(legacy).toList();
    for (var index = 0; index < markers.length; index++) {
      final marker = markers[index];
      final end =
          index + 1 < markers.length ? markers[index + 1].start : legacy.length;
      sections[marker.group(1)!] = legacy.substring(marker.end, end).trim();
    }

    Map<String, int> parseBonuses(String? value) {
      if (value == null) return {};
      return {
        for (final entry in value.split(','))
          if (RegExp(r'^(.+?)\s+([+-]\d+)$').firstMatch(entry.trim())
              case final match?)
            match.group(1)!.trim(): int.parse(match.group(2)!),
      };
    }

    List<String> parseList(String? value) => value == null
        ? []
        : value
            .split(',')
            .map((entry) => entry.trim())
            .where((entry) => entry.isNotEmpty && entry != '--')
            .toList();

    final parsedSkills = parseBonuses(sections['Skills']);
    if (parsedSkills.isNotEmpty) {
      values['skills'] = {...base.skills, ...parsedSkills};
    }
    final passive = RegExp(r'Passive Perception\s+(\d+)')
        .firstMatch(sections['Senses'] ?? '');
    if (passive != null) values['passivePerception'] = int.parse(passive[1]!);
    final senses = sections['Senses']?.replaceAll(
      RegExp(r',?\s*Passive Perception\s+\d+'),
      '',
    );
    if (senses != null && senses.trim().isNotEmpty) {
      values['senses'] = senses.trim();
    }
    for (final (source, target) in [
      ('Languages', 'languages'),
      ('Saving Throws', 'saves'),
      ('Damage Vulnerabilities', 'damageVulnerabilities'),
      ('Damage Resistances', 'resistances'),
      ('Damage Immunities', 'immunities'),
      ('Condition Immunities', 'conditionImmunities'),
    ]) {
      final section = sections[source];
      if (section == null || section.isEmpty || section == '--') continue;
      values[target] = target == 'saves'
          ? {...base.saves, ...parseBonuses(section)}
          : target == 'languages'
              ? section
              : parseList(section);
    }

    void addSection(String section, String target) {
      final description = sections[section];
      if (description == null || description.isEmpty) return;
      final entries = List<Map<String, dynamic>>.from(values[target] as List);
      entries.add({'name': section, 'description': description});
      values[target] = entries;
    }

    addSection('Traits', 'features');
    addSection('Actions', 'actions');
    addSection('Bonus Actions', 'bonusActions');
    addSection('Reactions', 'reactions');
    addSection('Legendary Actions', 'legendaryActions');
    return MonsterStats.fromMap(values);
  }

  bool get hasLegacyDetails =>
      features.isNotEmpty ||
      actions.isNotEmpty ||
      bonusActions.isNotEmpty ||
      reactions.isNotEmpty ||
      legendaryActions.isNotEmpty ||
      skills.isNotEmpty ||
      senses != null ||
      languages != null ||
      saves.isNotEmpty ||
      immunities.isNotEmpty ||
      conditionImmunities.isNotEmpty ||
      damageVulnerabilities.isNotEmpty ||
      resistances.isNotEmpty;
}
