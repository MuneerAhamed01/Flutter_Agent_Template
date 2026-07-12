import 'package:flame/collisions.dart';
import 'package:flame/components.dart';

/// Passive hitbox for future collision detection.
///
/// Registered on entities now so collision systems can be added in Step 4+
/// without restructuring entity composition. No collision response yet.
class EntityHitbox extends RectangleHitbox {
  EntityHitbox({
    required Vector2 size,
    Anchor anchor = Anchor.center,
  }) : super(
          size: size,
          anchor: anchor,
          isSolid: false,
        );
}
