import 'package:echo_core/echo_core.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('PlayerCollisionContact', () {
    test('merge combines all contact flags', () {
      const a = PlayerCollisionContact(ground: true);
      const b = PlayerCollisionContact(leftWall: true, ceiling: true);

      final merged = a.merge(b);

      expect(merged.ground, isTrue);
      expect(merged.leftWall, isTrue);
      expect(merged.ceiling, isTrue);
      expect(merged.rightWall, isFalse);
    });

    test('hasHorizontalBlock detects wall contact', () {
      const contact = PlayerCollisionContact(rightWall: true);
      expect(contact.hasHorizontalBlock, isTrue);
    });
  });
}
