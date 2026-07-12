import 'package:echo_app/game/viewport/echo_viewport_config.dart';
import 'package:flame/camera.dart';
import 'package:flame/components.dart';

/// Factory for the ECHO game camera with an explicit fixed-resolution viewport.
abstract final class EchoCameraConfig {
  /// Creates a [CameraComponent] with a [FixedResolutionViewport] at
  /// [EchoViewportConfig] resolution and baseline viewfinder settings.
  ///
  /// Future systems can extend behavior via [ConfigureCameraTask] and
  /// `camera.follow()`, `camera.setBounds()`, and viewfinder zoom.
  static CameraComponent create({World? world}) {
    final viewfinder = Viewfinder()
      ..anchor = Anchor.center
      ..zoom = 1.0;

    return CameraComponent.withFixedResolution(
      width: EchoViewportConfig.width,
      height: EchoViewportConfig.height,
      world: world,
      viewfinder: viewfinder,
    );
  }

  /// Applies explicit viewfinder defaults so startup does not rely on
  /// Flame's implicit defaults changing across versions.
  static void applyDefaults(CameraComponent camera) {
    camera.viewfinder
      ..anchor = Anchor.center
      ..zoom = 1.0;
  }
}
