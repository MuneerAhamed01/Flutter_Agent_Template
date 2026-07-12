import 'package:echo_app/game/entities/entity_role.dart';
import 'package:flame/components.dart';

/// Base runtime object for all world entities.
///
/// Subclasses add visuals and behaviour via composition ([EntityVisual],
/// future movement/collision components) rather than deep inheritance.
class EchoEntity extends PositionComponent {
  EchoEntity({
    required this.id,
    required this.role,
    super.position,
    super.size,
    super.anchor,
    super.angle,
    super.priority,
  });

  /// Stable identifier for save data, scripting, and debugging.
  final String id;

  /// High-level entity classification for systems and tooling.
  final EntityRole role;
}
