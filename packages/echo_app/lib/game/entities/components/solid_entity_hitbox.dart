import 'package:flame/collisions.dart';
import 'package:flame/components.dart';

/// Hitbox marker for static world geometry that blocks the player.
///
/// Environment platforms and future tile colliders use this type so the
/// collision resolver can distinguish solids from passive entity hitboxes.
class SolidEntityHitbox extends RectangleHitbox {
  SolidEntityHitbox({
    required Vector2 size,
    Anchor anchor = Anchor.topLeft,
  }) : super(
          size: size,
          anchor: anchor,
          isSolid: true,
        );
}
