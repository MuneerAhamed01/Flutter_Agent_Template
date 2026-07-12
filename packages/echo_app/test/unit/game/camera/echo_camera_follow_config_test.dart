import 'package:echo_app/game/camera/echo_camera_follow_config.dart';
import 'package:echo_app/game/viewport/echo_viewport_config.dart';
import 'package:echo_core/echo_core.dart';
import 'package:flame/experimental.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('EchoCameraFollowConfig', () {
    test('prototype uses viewport-sized world bounds', () {
      final config = EchoCameraFollowConfig.prototype();

      expect(config.deadZoneWidth, 160);
      expect(config.deadZoneHeight, 90);
      expect(config.maxSpeed, 480);
      expect(config.snapToTarget, isTrue);
      expect(config.worldBounds, isA<Rectangle>());
      final bounds = config.worldBounds! as Rectangle;
      expect(bounds.width, EchoViewportConfig.width);
      expect(bounds.height, EchoViewportConfig.height);
    });

    test('fromLevelBounds uses level camera dimensions', () {
      const levelBounds = LevelBounds(
        x: 0,
        y: 0,
        width: 1920,
        height: 736,
      );
      final config = EchoCameraFollowConfig.fromLevelBounds(levelBounds);
      final bounds = config.worldBounds! as Rectangle;

      expect(bounds.width, 1920);
      expect(bounds.height, 736);
    });
  });
}
