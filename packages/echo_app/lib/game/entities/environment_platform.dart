import 'package:echo_app/game/entities/components/rectangle_entity_visual.dart';
import 'package:echo_app/game/entities/components/solid_entity_hitbox.dart';
import 'package:flame/components.dart';
import 'package:flutter/painting.dart';

/// Static environment platform for collision and ground-detection testing.
///
/// Spawned in the [WorldLayerKind.environment] layer until Tiled level loading
/// replaces hand-placed geometry in Step 5.
class EnvironmentPlatform extends PositionComponent {
  EnvironmentPlatform({
    required super.position,
    required super.size,
    this.color = const Color(0xFF37474F),
    super.anchor = Anchor.center,
  });

  final Color color;

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    add(
      RectangleEntityVisual(
        size: size,
        color: color,
        anchor: anchor,
      ),
    );
    add(
      SolidEntityHitbox(
        size: size,
        anchor: anchor,
      ),
    );
  }
}
