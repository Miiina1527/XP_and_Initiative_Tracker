class DaggerheartCharacter {
  final String name;
  final int hp;
  final int maxHp;
  final int difficulty;
  final int? majorThreshold;
  final int? severeThreshold;
  final int level;
  final int stress;
  final int maxStress;
  final bool isEnemy;
  final String type;
  final String attack;
  final String moves;
  final int armor;
  final int maxArmor;
  final int classActions;
  final int heroicActions;
  final Map<String, dynamic>? adversarySource;

  const DaggerheartCharacter({
    required this.name,
    required this.hp,
    required this.maxHp,
    required this.difficulty,
    required this.majorThreshold,
    required this.severeThreshold,
    required this.level,
    required this.stress,
    required this.maxStress,
    required this.isEnemy,
    this.type = '',
    this.attack = '',
    this.moves = '',
    this.armor = 0,
    this.maxArmor = 0,
    this.classActions = 0,
    this.heroicActions = 0,
    this.adversarySource,
  });

  factory DaggerheartCharacter.fromAdversary(Map<String, dynamic> source) {
    int number(String field) {
      final value = int.tryParse(source[field] as String);
      if (value == null || value < 0) {
        throw FormatException('Invalid adversary $field: ${source[field]}');
      }
      return value;
    }

    final hp = number('hp');
    final tier = number('tier');
    if (hp < 1 || tier < 1) {
      throw const FormatException('Adversary HP and tier must be positive');
    }
    final rawThresholds = source['thresholds'] as String;
    int? major;
    int? severe;
    if (rawThresholds != 'None') {
      final parts = rawThresholds.split('/');
      if (parts.length != 2)
        throw FormatException('Invalid thresholds: $rawThresholds');
      major = int.tryParse(parts[0]);
      severe = parts[1] == 'None' ? null : int.tryParse(parts[1]);
      if (major == null ||
          major < 1 ||
          (parts[1] != 'None' && (severe == null || severe <= major))) {
        throw FormatException('Invalid thresholds: $rawThresholds');
      }
    }
    final rawStress = source['stress'] as String;
    final maxStress = rawStress == 'None' ? 0 : number('stress');
    return DaggerheartCharacter(
      name: source['name'] as String,
      hp: hp,
      maxHp: hp,
      difficulty: number('difficulty'),
      majorThreshold: major,
      severeThreshold: severe,
      level: tier,
      stress: 0,
      maxStress: maxStress,
      isEnemy: true,
      type: source['type'] as String,
      attack: source['attack'] as String,
      adversarySource: source,
    );
  }

  factory DaggerheartCharacter.fromMap(Map<dynamic, dynamic> map) {
    return DaggerheartCharacter(
      name: map['name'] as String,
      hp: map['hp'] as int,
      maxHp: map['maxHp'] as int,
      difficulty: map['difficulty'] as int,
      majorThreshold: map['majorThreshold'] as int?,
      severeThreshold: map['severeThreshold'] as int?,
      level: map['level'] as int,
      stress: map['stress'] as int,
      maxStress: map['maxStress'] as int,
      isEnemy: map['isEnemy'] as bool,
      type: map['type'] as String? ?? '',
      attack: map['attack'] as String? ?? '',
      moves: map['moves'] as String? ?? '',
      armor: map['armor'] as int? ?? 0,
      maxArmor: map['maxArmor'] as int? ?? 0,
      classActions: map['classActions'] as int? ?? 0,
      heroicActions: map['heroicActions'] as int? ?? 0,
      adversarySource: map['adversarySource'] == null
          ? null
          : Map<String, dynamic>.from(map['adversarySource'] as Map),
    );
  }

  Map<String, dynamic> toMap() => {
        'name': name,
        'hp': hp,
        'maxHp': maxHp,
        'difficulty': difficulty,
        'majorThreshold': majorThreshold,
        'severeThreshold': severeThreshold,
        'level': level,
        'stress': stress,
        'maxStress': maxStress,
        'isEnemy': isEnemy,
        'type': type,
        'attack': attack,
        'moves': moves,
        'armor': armor,
        'maxArmor': maxArmor,
        'classActions': classActions,
        'heroicActions': heroicActions,
        if (adversarySource != null) 'adversarySource': adversarySource,
      };

  String get thresholdDisplay => majorThreshold == null
      ? '—'
      : '$majorThreshold/${severeThreshold ?? '—'}';

  String get stressLimitDisplay =>
      adversarySource?['stress'] == 'None' && maxStress == 0
          ? '—'
          : '$maxStress';

  DaggerheartCharacter copyWith({
    String? name,
    int? hp,
    int? maxHp,
    int? difficulty,
    int? majorThreshold,
    int? severeThreshold,
    int? level,
    int? stress,
    int? maxStress,
    bool? isEnemy,
    String? type,
    String? attack,
    String? moves,
    int? armor,
    int? maxArmor,
    int? classActions,
    int? heroicActions,
    Map<String, dynamic>? adversarySource,
  }) =>
      DaggerheartCharacter(
        name: name ?? this.name,
        hp: hp ?? this.hp,
        maxHp: maxHp ?? this.maxHp,
        difficulty: difficulty ?? this.difficulty,
        majorThreshold: majorThreshold ?? this.majorThreshold,
        severeThreshold: severeThreshold ?? this.severeThreshold,
        level: level ?? this.level,
        stress: stress ?? this.stress,
        maxStress: maxStress ?? this.maxStress,
        isEnemy: isEnemy ?? this.isEnemy,
        type: type ?? this.type,
        attack: attack ?? this.attack,
        moves: moves ?? this.moves,
        armor: armor ?? this.armor,
        maxArmor: maxArmor ?? this.maxArmor,
        classActions: classActions ?? this.classActions,
        heroicActions: heroicActions ?? this.heroicActions,
        adversarySource: adversarySource ?? this.adversarySource,
      );

  DaggerheartCharacter applyDamage(int damage, {bool useArmor = false}) {
    if (damage < 0) throw ArgumentError.value(damage, 'damage');
    final marks = damage == 0
        ? 0
        : severeThreshold != null && damage >= severeThreshold!
            ? 3
            : majorThreshold != null && damage >= majorThreshold!
                ? 2
                : 1;
    final reducedMarks = useArmor && marks > 0 ? marks - 1 : marks;
    if (useArmor && marks > 0 && armor >= maxArmor) {
      throw StateError('No armor slots available');
    }
    return copyWith(
      hp: (hp - reducedMarks).clamp(0, maxHp),
      armor: armor + (useArmor && marks > 0 ? 1 : 0),
    );
  }
}
