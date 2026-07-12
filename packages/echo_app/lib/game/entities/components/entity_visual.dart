import 'package:flame/components.dart';

/// Visual representation for an [EchoEntity].
///
/// Decouples rendering from entity logic so sprites, shapes, and animations
/// can be swapped without changing the entity class.
abstract class EntityVisual extends PositionComponent {
  EntityVisual({
    required super.size,
    super.position,
    super.anchor,
    super.angle,
    super.priority,
  });
}
