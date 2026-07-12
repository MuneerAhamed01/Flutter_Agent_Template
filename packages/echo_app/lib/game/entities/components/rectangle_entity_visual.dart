import 'package:echo_app/game/entities/components/entity_visual.dart';
import 'package:flame/components.dart';
import 'package:flutter/painting.dart';

/// Simple colored rectangle placeholder for entities without sprite assets.
class RectangleEntityVisual extends EntityVisual {
  RectangleEntityVisual({
    required super.size,
    required this.color,
    super.position,
    super.anchor,
  });

  final Color color;

  @override
  void render(Canvas canvas) {
    canvas.drawRect(size.toRect(), Paint()..color = color);
  }
}
