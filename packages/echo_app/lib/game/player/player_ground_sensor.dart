import 'package:echo_app/game/entities/components/solid_entity_hitbox.dart';
import 'package:echo_app/game/echo_game.dart';
import 'package:echo_core/echo_core.dart';
import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame/geometry.dart';

/// Ground probe using a short downward raycast from the player's feet.
abstract final class PlayerGroundSensor {
  /// Returns true when solid geometry is detected below [playerHitbox].
  static bool probe({
    required EchoGame game,
    required ShapeHitbox playerHitbox,
    required PlayerMovementConfig config,
  }) {
    final aabb = playerHitbox.aabb;
    final origin = Vector2(
      aabb.center.x,
      aabb.max.y - 0.5,
    );
    final ray = Ray2(origin: origin, direction: Vector2(0, 1));

    final result = game.collisionDetection.raycast(
      ray,
      maxDistance: config.groundCheckDistance,
      hitboxFilter: (hitbox) =>
          hitbox != playerHitbox && hitbox is SolidEntityHitbox,
    );

    return result != null;
  }
}
