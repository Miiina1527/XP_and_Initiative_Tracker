enum Pf2Adjustment { normal, elite, weak }

class Pf2AdjustedStats {
  const Pf2AdjustedStats({
    required this.level,
    required this.hp,
    required this.ac,
    required this.modifier,
  });

  final int level;
  final int? hp;
  final int? ac;
  final int modifier;
}

Pf2AdjustedStats adjustPf2({
  required int level,
  required int? hp,
  required int? ac,
  required Pf2Adjustment adjustment,
}) {
  if (adjustment == Pf2Adjustment.normal) {
    return Pf2AdjustedStats(level: level, hp: hp, ac: ac, modifier: 0);
  }
  if (adjustment == Pf2Adjustment.weak && level < 1) {
    throw ArgumentError('The weak HP table does not cover this level.');
  }
  final elite = adjustment == Pf2Adjustment.elite;
  final hpChange = elite
      ? (level <= 1
          ? 10
          : level <= 4
              ? 15
              : level <= 19
                  ? 20
                  : 30)
      : (level <= 2
          ? 10
          : level <= 5
              ? 15
              : level <= 20
                  ? 20
                  : 30);
  final adjustedHp = hp == null ? null : hp + (elite ? hpChange : -hpChange);
  if (adjustedHp != null && adjustedHp < 1) {
    throw ArgumentError('The adjustment would leave the creature without HP.');
  }
  final modifier = elite ? 2 : -2;
  final adjustedLevel =
      elite ? (level == -1 ? 1 : level + 1) : (level == 1 ? -1 : level - 1);
  return Pf2AdjustedStats(
    level: adjustedLevel,
    hp: adjustedHp,
    ac: ac == null ? null : ac + modifier,
    modifier: modifier,
  );
}
