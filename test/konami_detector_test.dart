import 'package:flutter_test/flutter_test.dart';
import 'package:xp_and_initiative_tracker/utils/konami_detector.dart';

void main() {
  const sequence = [
    KonamiInput.up,
    KonamiInput.up,
    KonamiInput.down,
    KonamiInput.down,
    KonamiInput.left,
    KonamiInput.right,
    KonamiInput.left,
    KonamiInput.right,
    KonamiInput.b,
    KonamiInput.a,
  ];

  test('recognizes the sequence and resets after completion', () {
    final detector = KonamiDetector();
    for (final input in sequence.take(sequence.length - 1)) {
      expect(detector.add(input), isFalse);
    }
    expect(detector.add(sequence.last), isTrue);
    expect(detector.add(sequence.last), isFalse);
  });

  test('keeps a matching prefix after an unexpected input', () {
    final detector = KonamiDetector();
    expect(detector.add(KonamiInput.up), isFalse);
    for (final input in sequence.take(sequence.length - 1)) {
      expect(detector.add(input), isFalse);
    }
    expect(detector.add(sequence.last), isTrue);
  });
}
