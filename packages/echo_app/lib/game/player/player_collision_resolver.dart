import 'package:echo_app/game/entities/components/solid_entity_hitbox.dart';
import 'package:echo_core/echo_core.dart';
import 'package:flame/collisions.dart';
import 'package:flame/components.dart';

/// Axis-separated AABB collision resolution for platformer movement.
///
/// Operates on Flame hitbox AABBs without a physics engine. The resolver
/// returns an adjusted delta and [PlayerCollisionContact] flags for the
/// movement system.
abstract final class PlayerCollisionResolver {
  /// Resolves [delta] against [solids] using horizontal-then-vertical separation.
  static ({Vector2 delta, PlayerCollisionContact contact}) resolve({
    required ShapeHitbox playerHitbox,
    required Vector2 delta,
    required Iterable<ShapeHitbox> solids,
  }) {
    var contact = PlayerCollisionContact.empty;
    var resolvedX = delta.x;
    var resolvedY = delta.y;

    if (resolvedX != 0) {
      final moved = _translatedAabb(playerHitbox.aabb, Vector2(resolvedX, 0));
      for (final solid in solids) {
        if (!_intersects(moved, solid.aabb)) {
          continue;
        }

        if (resolvedX > 0) {
          final penetration = moved.max.x - solid.aabb.min.x;
          if (penetration > 0) {
            resolvedX -= penetration;
            contact = contact.merge(
              const PlayerCollisionContact(rightWall: true),
            );
          }
        } else {
          final penetration = solid.aabb.max.x - moved.min.x;
          if (penetration > 0) {
            resolvedX += penetration;
            contact = contact.merge(
              const PlayerCollisionContact(leftWall: true),
            );
          }
        }
      }
    }

    if (resolvedY != 0) {
      final moved = _translatedAabb(
        playerHitbox.aabb,
        Vector2(resolvedX, resolvedY),
      );
      for (final solid in solids) {
        if (!_intersects(moved, solid.aabb)) {
          continue;
        }

        if (resolvedY > 0) {
          final penetration = moved.max.y - solid.aabb.min.y;
          if (penetration > 0) {
            resolvedY -= penetration;
            contact = contact.merge(const PlayerCollisionContact(ground: true));
          }
        } else {
          final penetration = solid.aabb.max.y - moved.min.y;
          if (penetration > 0) {
            resolvedY += penetration;
            contact = contact.merge(const PlayerCollisionContact(ceiling: true));
          }
        }
      }
    }

    return (delta: Vector2(resolvedX, resolvedY), contact: contact);
  }

  static bool _intersects(Aabb2 a, Aabb2 b) => a.intersectsWithAabb2(b);

  static Aabb2 _translatedAabb(Aabb2 source, Vector2 delta) {
    return Aabb2.minMax(source.min + delta, source.max + delta);
  }

  /// Returns active solid hitboxes from the collision broadphase, excluding [self].
  static Iterable<ShapeHitbox> collectSolids(
    Iterable<Hitbox<Hitbox>> items, {
    required ShapeHitbox self,
  }) {
    return items.whereType<ShapeHitbox>().where(
      (hitbox) => hitbox != self && hitbox is SolidEntityHitbox,
    );
  }
}
