import 'package:echo_core/src/level/level_bounds.dart';
import 'package:echo_core/src/level/level_collision_shape.dart';
import 'package:echo_core/src/level/level_id.dart';
import 'package:echo_core/src/level/level_spawn_point.dart';
import 'package:echo_core/src/level/spawn_point_kind.dart';
import 'package:echo_core/src/puzzle/puzzle_node_definition.dart';

/// Parsed level data produced by [TmxLevelParser].
///
/// Independent of Flame — the app-layer [LevelBuilder] converts this into
/// runtime components.
class LevelDefinition {
  const LevelDefinition({
    required this.id,
    required this.mapBounds,
    required this.cameraBounds,
    required this.spawnPoints,
    required this.collisionShapes,
    required this.puzzleNodes,
    required this.tileWidth,
    required this.tileHeight,
    required this.mapWidthTiles,
    required this.mapHeightTiles,
    required this.tileLayerNames,
  });

  final LevelId id;
  final LevelBounds mapBounds;
  final LevelBounds cameraBounds;
  final List<LevelSpawnPoint> spawnPoints;
  final List<LevelCollisionShape> collisionShapes;
  final List<PuzzleNodeDefinition> puzzleNodes;
  final int tileWidth;
  final int tileHeight;
  final int mapWidthTiles;
  final int mapHeightTiles;

  /// Names of tile layers present in the source map (for rendering).
  final List<String> tileLayerNames;

  /// The player spawn point, if defined.
  LevelSpawnPoint? get playerSpawn {
    for (final point in spawnPoints) {
      if (point.kind == SpawnPointKind.player) {
        return point;
      }
    }
    return null;
  }

  /// All checkpoint spawn markers.
  Iterable<LevelSpawnPoint> get checkpointSpawns sync* {
    for (final point in spawnPoints) {
      if (point.kind == SpawnPointKind.checkpoint) {
        yield point;
      }
    }
  }
}
