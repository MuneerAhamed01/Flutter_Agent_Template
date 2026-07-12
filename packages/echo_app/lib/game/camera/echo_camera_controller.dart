import 'package:echo_app/game/camera/behaviors/dead_zone_follow_behavior.dart';
import 'package:echo_app/game/camera/echo_camera_config.dart';
import 'package:echo_app/game/camera/echo_camera_follow_config.dart';
import 'package:echo_app/game/world/echo_world.dart';
import 'package:flame/components.dart';

/// Camera behaviour for the runtime world.
///
/// Extends [EchoCameraConfig] factory defaults with follow-target support,
/// dead-zone scrolling, smoothing, and optional world bounds.
abstract final class EchoCameraController {
  /// Attaches the camera to [world] if not already bound.
  static void attachWorld(CameraComponent camera, EchoWorld world) {
    if (camera.world != world) {
      camera.world = world;
    }
  }

  /// Follows [target] using dead-zone scrolling and optional world bounds.
  static void followTarget(
    CameraComponent camera,
    PositionComponent target, {
    EchoCameraFollowConfig config = const EchoCameraFollowConfig(),
  }) {
    EchoCameraConfig.applyDefaults(camera);
    camera.stop();
    camera.viewfinder.add(
      DeadZoneFollowBehavior(
        target: target,
        owner: camera.viewfinder,
        deadZoneSize: Vector2(config.deadZoneWidth, config.deadZoneHeight),
        maxSpeed: config.maxSpeed,
      ),
    );
    if (config.snapToTarget) {
      camera.viewfinder.position = target.position;
    }
    final bounds = config.worldBounds;
    if (bounds != null) {
      camera.setBounds(bounds, considerViewport: true);
    }
  }
}
