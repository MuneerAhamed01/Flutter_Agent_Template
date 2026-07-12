import 'package:echo_core/src/level/level_collision_kind.dart';

/// Axis-aligned collision rectangle from a Tiled object layer.
class LevelCollisionShape {
  const LevelCollisionShape({
    required this.id,
    required this.x,
    required this.y,
    required this.width,
    required this.height,
    this.kind = LevelCollisionKind.solid,
    this.name = '',
  });

  final int id;
  final double x;
  final double y;
  final double width;
  final double height;
  final LevelCollisionKind kind;
  final String name;

  /// Center anchor for [EnvironmentPlatform]-style placement.
  ({double x, double y}) get center => (
    x: x + width / 2,
    y: y + height / 2,
  );
}
