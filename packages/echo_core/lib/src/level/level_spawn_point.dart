import 'package:echo_core/src/level/spawn_point_kind.dart';

/// A spawn marker extracted from a Tiled object layer.
class LevelSpawnPoint {
  const LevelSpawnPoint({
    required this.id,
    required this.kind,
    required this.x,
    required this.y,
    required this.width,
    required this.height,
    this.name = '',
    this.objectType = '',
  });

  final int id;
  final SpawnPointKind kind;
  final double x;
  final double y;
  final double width;
  final double height;
  final String name;
  final String objectType;

  /// Spawn position at the horizontal center and bottom of the marker.
  ({double x, double y}) get feetPosition => (
    x: x + width / 2,
    y: y + height,
  );
}
