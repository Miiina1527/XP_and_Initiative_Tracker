import 'package:flutter_test/flutter_test.dart';
import 'package:xp_and_initiative_tracker/utils/pf2_adjustment.dart';

void main() {
  test('elite HP uses the starting-level boundaries', () {
    for (final (level, increase) in [
      (-1, 10),
      (1, 10),
      (2, 15),
      (4, 15),
      (5, 20),
      (19, 20),
      (20, 30)
    ]) {
      final result = adjustPf2(
        level: level,
        hp: 100,
        ac: 15,
        adjustment: Pf2Adjustment.elite,
      );
      expect(result.hp, 100 + increase);
      expect(result.ac, 17);
      expect(result.modifier, 2);
      expect(result.level, level == -1 ? 1 : level + 1);
    }
  });

  test('weak HP uses the starting-level boundaries', () {
    for (final (level, decrease) in [
      (1, 10),
      (2, 10),
      (3, 15),
      (5, 15),
      (6, 20),
      (20, 20),
      (21, 30)
    ]) {
      final result = adjustPf2(
        level: level,
        hp: 100,
        ac: 15,
        adjustment: Pf2Adjustment.weak,
      );
      expect(result.hp, 100 - decrease);
      expect(result.ac, 13);
      expect(result.modifier, -2);
      expect(result.level, level == 1 ? -1 : level - 1);
    }
  });

  test('unknown HP stays unknown and invalid weak adjustments are rejected',
      () {
    final result = adjustPf2(
      level: 2,
      hp: null,
      ac: null,
      adjustment: Pf2Adjustment.elite,
    );
    expect(result.hp, isNull);
    expect(result.ac, isNull);
    expect(
      () => adjustPf2(level: 0, hp: 8, ac: 12, adjustment: Pf2Adjustment.weak),
      throwsArgumentError,
    );
    expect(
      () => adjustPf2(level: 1, hp: 5, ac: 12, adjustment: Pf2Adjustment.weak),
      throwsArgumentError,
    );
  });
}
