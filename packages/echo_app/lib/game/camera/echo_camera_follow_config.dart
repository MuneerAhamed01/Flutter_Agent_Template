import 'package:echo_app/game/viewport/echo_viewport_config.dart';
import 'package:echo_core/echo_core.dart';
import 'package:flame/experimental.dart';

/// Tunable camera follow parameters for the runtime world.
class EchoCameraFollowConfig {
  const EchoCameraFollowConfig({
    this.maxSpeed = 480,
    this.deadZoneWidth = 160,
    this.deadZoneHeight = 90,
    this.snapToTarget = true,
    this.worldBounds,
  });

  /// Maximum viewfinder scroll speed (pixels per second).
  final double maxSpeed;

  /// Inner rectangle width — camera idle while target stays inside.
  final double deadZoneWidth;

  /// Inner rectangle height — camera idle while target stays inside.
  final double deadZoneHeight;

  /// When true, viewfinder snaps to [target] on follow start.
  final bool snapToTarget;

  /// Optional world bounds; viewport is kept inside when set.
  final Shape? worldBounds;

  /// Defaults for the current single-screen prototype level.
  static EchoCameraFollowConfig prototype() {
    return EchoCameraFollowConfig(
      worldBounds: Rectangle.fromLTWH(
        0,
        0,
        EchoViewportConfig.width,
        EchoViewportConfig.height,
      ),
    );
  }

  /// Camera bounds derived from a loaded [LevelBounds].
  static EchoCameraFollowConfig fromLevelBounds(LevelBounds bounds) {
    return EchoCameraFollowConfig(
      worldBounds: Rectangle.fromLTWH(
        bounds.x,
        bounds.y,
        bounds.width,
        bounds.height,
      ),
    );
  }
}
