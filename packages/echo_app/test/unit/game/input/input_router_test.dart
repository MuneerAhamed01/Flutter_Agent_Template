import 'package:echo_app/game/input/input_intent.dart';
import 'package:echo_app/game/input/input_router.dart';
import 'package:flame/components.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('InputIntent', () {
    test('zero has no movement', () {
      expect(InputIntent.zero.hasMovement, isFalse);
      expect(InputIntent.zero.asVector, Vector2.zero());
      expect(InputIntent.zero.jumpPressed, isFalse);
    });

    test('asVector maps horizontal and vertical', () {
      const intent = InputIntent(horizontal: 1, vertical: -1);
      expect(intent.asVector.x, 1);
      expect(intent.asVector.y, -1);
      expect(intent.hasMovement, isTrue);
    });

    test('toPlayerSnapshot maps to core snapshot', () {
      const intent = InputIntent(
        horizontal: -1,
        jumpPressed: true,
        runHeld: true,
      );
      final snapshot = intent.toPlayerSnapshot();
      expect(snapshot.horizontal, -1);
      expect(snapshot.jumpPressed, isTrue);
      expect(snapshot.runHeld, isTrue);
    });
  });

  group('InputRouter', () {
    test('exposes zero intent by default', () {
      final router = InputRouter();
      expect(router.intent, InputIntent.zero);
    });

    test('keyboard arrow keys update horizontal intent', () {
      final router = InputRouter();
      router.onKeyEvent(
        const KeyDownEvent(
          physicalKey: PhysicalKeyboardKey.arrowRight,
          logicalKey: LogicalKeyboardKey.arrowRight,
          character: null,
          timeStamp: Duration.zero,
        ),
        {LogicalKeyboardKey.arrowRight},
      );

      expect(router.intent.horizontal, 1);
      expect(router.intent.vertical, 0);
    });

    test('space produces edge-triggered jumpPressed', () {
      final router = InputRouter();
      router.onKeyEvent(
        const KeyDownEvent(
          physicalKey: PhysicalKeyboardKey.space,
          logicalKey: LogicalKeyboardKey.space,
          character: ' ',
          timeStamp: Duration.zero,
        ),
        {LogicalKeyboardKey.space},
      );

      expect(router.intent.jumpPressed, isTrue);
      expect(router.toPlayerInput().jumpPressed, isTrue);
    });

    test('shift sets runHeld', () {
      final router = InputRouter();
      router.onKeyEvent(
        const KeyDownEvent(
          physicalKey: PhysicalKeyboardKey.shiftLeft,
          logicalKey: LogicalKeyboardKey.shiftLeft,
          character: null,
          timeStamp: Duration.zero,
        ),
        {LogicalKeyboardKey.shiftLeft},
      );

      expect(router.intent.runHeld, isTrue);
    });
  });
}
