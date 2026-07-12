import 'package:echo_app/game/entities/components/entity_visual.dart';
import 'package:flame/components.dart';
import 'package:flutter/painting.dart';

/// Sprite-based visual loaded through the asset pipeline.
///
/// Swap a [RectangleEntityVisual] for this component once the matching asset
/// is registered in [ImageAssetLoader] — no entity class changes required.
class SpriteEntityVisual extends EntityVisual {
  SpriteEntityVisual({
    required this.sprite,
    required super.size,
    super.position,
    super.anchor,
    this.facingLeft = false,
    this.animationClip = 'idle',
  });

  final Sprite sprite;
  bool facingLeft;
  String animationClip;

  @override
  void render(Canvas canvas) {
    canvas.save();
    if (facingLeft) {
      canvas.translate(size.x, 0);
      canvas.scale(-1.0, 1.0);
    }
    sprite.render(
      canvas,
      position: Vector2.zero(),
      size: size,
      anchor: anchor,
    );
    canvas.restore();
  }
}
