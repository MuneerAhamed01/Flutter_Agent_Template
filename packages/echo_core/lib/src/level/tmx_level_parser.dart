import 'package:echo_core/src/level/level_bounds.dart';
import 'package:echo_core/src/level/level_collision_kind.dart';
import 'package:echo_core/src/level/level_collision_shape.dart';
import 'package:echo_core/src/level/level_definition.dart';
import 'package:echo_core/src/level/level_id.dart';
import 'package:echo_core/src/level/level_layer_names.dart';
import 'package:echo_core/src/level/level_load_exception.dart';
import 'package:echo_core/src/level/level_spawn_point.dart';
import 'package:echo_core/src/level/spawn_point_kind.dart';
import 'package:echo_core/src/puzzle/interaction_capabilities.dart';
import 'package:echo_core/src/puzzle/puzzle_id.dart';
import 'package:echo_core/src/puzzle/puzzle_node_definition.dart';
import 'package:echo_core/src/puzzle/puzzle_node_state.dart';
import 'package:tiled/tiled.dart';

/// Parses Tiled `.tmx` XML into a domain [LevelDefinition].
///
/// Pure Dart — no Flame imports. Object-group conventions are documented in
/// [LevelLayerNames].
abstract final class TmxLevelParser {
  /// Parses [tmxContents] into a [LevelDefinition].
  ///
  /// [fallbackId] is used when the map has no `level_id` property.
  static LevelDefinition parse(
    String tmxContents, {
    required String fallbackId,
  }) {
    final tiledMap = TileMapParser.parseTmx(tmxContents);
    return _mapToDefinition(tiledMap, fallbackId: fallbackId);
  }

  static LevelDefinition _mapToDefinition(
    TiledMap map, {
    required String fallbackId,
  }) {
    final levelId = LevelId(
      map.properties.getValue('level_id') as String? ?? fallbackId,
    );

    final mapBounds = LevelBounds(
      x: 0,
      y: 0,
      width: map.width * map.tileWidth.toDouble(),
      height: map.height * map.tileHeight.toDouble(),
    );

    final cameraBounds = _readCameraBounds(map.properties, mapBounds);

    final spawnPoints = <LevelSpawnPoint>[];
    final collisionShapes = <LevelCollisionShape>[];
    final puzzleNodes = <PuzzleNodeDefinition>[];
    final tileLayerNames = <String>[];

    for (final layer in map.layers) {
      if (!layer.visible) {
        continue;
      }

      if (layer is TileLayer) {
        if (LevelLayerNames.tileLayers.contains(layer.name)) {
          tileLayerNames.add(layer.name);
        }
        continue;
      }

      if (layer is ObjectGroup) {
        _parseObjectGroup(
          layer,
          spawnPoints,
          collisionShapes,
          puzzleNodes,
        );
      }

      if (layer is Group) {
        for (final child in layer.layers) {
          if (child is TileLayer &&
              LevelLayerNames.tileLayers.contains(child.name)) {
            tileLayerNames.add(child.name);
          }
          if (child is ObjectGroup) {
            _parseObjectGroup(
              child,
              spawnPoints,
              collisionShapes,
              puzzleNodes,
            );
          }
        }
      }
    }

    return LevelDefinition(
      id: levelId,
      mapBounds: mapBounds,
      cameraBounds: cameraBounds,
      spawnPoints: List.unmodifiable(spawnPoints),
      collisionShapes: List.unmodifiable(collisionShapes),
      puzzleNodes: List.unmodifiable(puzzleNodes),
      tileWidth: map.tileWidth,
      tileHeight: map.tileHeight,
      mapWidthTiles: map.width,
      mapHeightTiles: map.height,
      tileLayerNames: List.unmodifiable(tileLayerNames),
    );
  }

  static LevelBounds _readCameraBounds(
    CustomProperties properties,
    LevelBounds mapBounds,
  ) {
    final x = _readDoubleProperty(properties, 'camera_x') ?? mapBounds.x;
    final y = _readDoubleProperty(properties, 'camera_y') ?? mapBounds.y;
    final width =
        _readDoubleProperty(properties, 'camera_width') ?? mapBounds.width;
    final height =
        _readDoubleProperty(properties, 'camera_height') ?? mapBounds.height;

    return LevelBounds(x: x, y: y, width: width, height: height);
  }

  static double? _readDoubleProperty(CustomProperties properties, String key) {
    final value = properties.getValue(key);
    if (value == null) {
      return null;
    }
    if (value is num) {
      return value.toDouble();
    }
    if (value is String) {
      return double.tryParse(value);
    }
    return null;
  }

  static void _parseObjectGroup(
    ObjectGroup group,
    List<LevelSpawnPoint> spawnPoints,
    List<LevelCollisionShape> collisionShapes,
    List<PuzzleNodeDefinition> puzzleNodes,
  ) {
    final groupName = group.name.toLowerCase();

    for (final object in group.objects) {
      if (!object.visible) {
        continue;
      }

      if (groupName == LevelLayerNames.collision) {
        collisionShapes.add(_collisionFromObject(object));
        continue;
      }

      if (groupName == LevelLayerNames.spawns) {
        spawnPoints.add(_spawnFromObject(object));
        continue;
      }

      if (groupName == LevelLayerNames.interactive) {
        puzzleNodes.add(_puzzleNodeFromObject(object));
      }
    }
  }

  static LevelCollisionShape _collisionFromObject(TiledObject object) {
    final kind = _collisionKindFromType(object.type);
    return LevelCollisionShape(
      id: object.id,
      x: object.x,
      y: object.y,
      width: object.width,
      height: object.height,
      kind: kind,
      name: object.name,
    );
  }

  static LevelCollisionKind _collisionKindFromType(String type) {
    return switch (type.toLowerCase()) {
      'one_way' || 'oneway' => LevelCollisionKind.oneWay,
      'hazard' => LevelCollisionKind.hazard,
      'moving' => LevelCollisionKind.moving,
      _ => LevelCollisionKind.solid,
    };
  }

  static LevelSpawnPoint _spawnFromObject(TiledObject object) {
    final marker = _spawnKindFromObject(object);
    return LevelSpawnPoint(
      id: object.id,
      kind: marker,
      x: object.x,
      y: object.y,
      width: object.width,
      height: object.height,
      name: object.name,
      objectType: object.type,
    );
  }

  static SpawnPointKind _spawnKindFromObject(TiledObject object) {
    final tokens = <String>{
      object.type.toLowerCase(),
      object.name.toLowerCase(),
      object.properties.getValue('spawn')?.toString().toLowerCase() ?? '',
    };

    if (tokens.contains('player')) {
      return SpawnPointKind.player;
    }
    if (tokens.contains('checkpoint')) {
      return SpawnPointKind.checkpoint;
    }
    return SpawnPointKind.object;
  }

  static PuzzleNodeDefinition _puzzleNodeFromObject(TiledObject object) {
    final properties = <String, String>{};
    for (final property in object.properties) {
      properties[property.name] = property.value.toString();
    }

    final objectId = int.tryParse(properties['object_id'] ?? '') ?? object.id;
    final triggerId = properties['trigger_id'] ?? '';
    final targetIds = _parseTargetIds(
      properties['target_id'] ?? properties['targets'],
    );

    return PuzzleNodeDefinition(
      id: objectId,
      objectType: object.type,
      x: object.x,
      y: object.y,
      width: object.width,
      height: object.height,
      name: object.name,
      puzzleId: PuzzleId(properties['puzzle_id'] ?? PuzzleId.main.value),
      triggerId: triggerId,
      targetIds: targetIds,
      properties: properties,
      initialState: puzzleNodeStateFromProperty(properties['initial_state']),
      capabilities: InteractionCapabilities.fromProperties(properties),
    );
  }

  static List<int> _parseTargetIds(String? raw) {
    if (raw == null || raw.trim().isEmpty) {
      return const [];
    }
    return raw
        .split(',')
        .map((part) => int.tryParse(part.trim()))
        .whereType<int>()
        .toList();
  }
}

/// Validates a parsed [LevelDefinition].
abstract final class LevelDefinitionValidator {
  static void validate(LevelDefinition definition) {
    if (definition.playerSpawn == null) {
      throw LevelLoadException(
        'Level "${definition.id.value}" is missing a player spawn in the '
        '"${LevelLayerNames.spawns}" object group.',
      );
    }

    for (final shape in definition.collisionShapes) {
      if (shape.width <= 0 || shape.height <= 0) {
        throw LevelLoadException(
          'Collision object ${shape.id} in level "${definition.id.value}" '
          'has invalid size (${shape.width}×${shape.height}).',
        );
      }

      if (shape.kind != LevelCollisionKind.solid) {
        // Future kinds are accepted but not simulated in Step 5.
        continue;
      }
    }

    if (definition.cameraBounds.width <= 0 ||
        definition.cameraBounds.height <= 0) {
      throw LevelLoadException(
        'Level "${definition.id.value}" has invalid camera bounds.',
      );
    }
  }
}
