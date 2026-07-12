import 'package:echo_app/game/camera/echo_camera_config.dart';
import 'package:echo_app/game/viewport/echo_viewport_config.dart';
import 'package:flame/camera.dart';
import 'package:flame/components.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('EchoCameraConfig', () {
    test('creates camera with fixed 1280x720 viewport', () {
      final camera = EchoCameraConfig.create();

      expect(camera.viewport, isA<FixedResolutionViewport>());
      final viewport = camera.viewport as FixedResolutionViewport;
      expect(viewport.resolution.x, EchoViewportConfig.width);
      expect(viewport.resolution.y, EchoViewportConfig.height);
    });

    test('applyDefaults sets viewfinder anchor and zoom', () {
      final camera = EchoCameraConfig.create();
      camera.viewfinder
        ..anchor = Anchor.topLeft
        ..zoom = 2.0;

      EchoCameraConfig.applyDefaults(camera);

      expect(camera.viewfinder.anchor, Anchor.center);
      expect(camera.viewfinder.zoom, 1.0);
    });
  });
}
