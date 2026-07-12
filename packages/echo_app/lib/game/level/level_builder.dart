import 'package:echo_app/game/bootstrap/bootstrap_context.dart';
import 'package:echo_app/game/entities/environment_platform.dart';
import 'package:echo_app/game/entities/player/placeholder_player.dart';
import 'package:echo_app/game/level/level_layer_mapper.dart';
import 'package:echo_app/game/level/level_loader.dart';
import 'package:echo_app/game/level/level_runtime.dart';
import 'package:echo_app/game/level/level_tiled_renderer.dart';
import 'package:echo_app/game/player/player_debug_config.dart';
import 'package:echo_app/game/puzzle/interaction_system.dart';
import 'package:echo_app/game/puzzle/puzzle_builder.dart';
import 'package:echo_app/game/world/echo_world.dart';
import 'package:echo_app/game/world/world_layer_kind.dart';
import 'package:echo_core/echo_core.dart';
import 'package:flame/components.dart';

export 'package:echo_app/game/level/level_loader.dart' show LevelLoadResult;

/// Constructs runtime world content from a loaded [LevelLoadResult].
class LevelBuilder {
  LevelBuilder({
    this.debugConfig = PlayerDebugConfig.disabled,
    PuzzleBuilder? puzzleBuilder,
  }) : _puzzleBuilder = puzzleBuilder ?? PuzzleBuilder();

  final PlayerDebugConfig debugConfig;
  final PuzzleBuilder _puzzleBuilder;

  /// Builds collision, tiles, player, and puzzle registration into [world].
  Future<LevelRuntime> build({
    required LevelLoadResult loadResult,
    required EchoWorld world,
    required BootstrapContext context,
  }) async {
    final definition = loadResult.definition;
    final spawned = <Component>[];

    final tiled = await LevelTiledRenderer.createComponent(
      game: context.game,
      tmxContents: loadResult.tmxContents,
      definition: definition,
      assetPrefix: _assetDirectory(loadResult.assetPath),
    );

    if (tiled != null) {
      final layer = LevelLayerMapper.primaryTileLayer(
        definition.tileLayerNames,
      );
      world.addToLayer(layer, tiled);
      spawned.add(tiled);
    }

    for (final shape in definition.collisionShapes) {
      if (shape.kind != LevelCollisionKind.solid) {
        continue;
      }

      final center = shape.center;
      final platform = EnvironmentPlatform(
        position: Vector2(center.x, center.y),
        size: Vector2(shape.width, shape.height),
      );
      world.addToLayer(WorldLayerKind.environment, platform);
      spawned.add(platform);
    }

    final player = _spawnPlayer(
      world: world,
      context: context,
      definition: definition,
    );
    spawned.add(player);

    final puzzleRuntime = PuzzleRuntime();
    final puzzleResult = _puzzleBuilder.build(
      definition: definition,
      world: world,
      runtime: puzzleRuntime,
      debugMarkers: true,
    );
    spawned.addAll(puzzleResult.markers);

    InteractionSystem? interactionSystem;
    if (puzzleResult.markers.isNotEmpty) {
      interactionSystem = InteractionSystem(
        inputRouter: context.game.inputRouter,
        runtime: puzzleResult.runtime,
        markers: puzzleResult.markers,
      );
      await context.game.add(interactionSystem);
      spawned.add(interactionSystem);
    }

    return LevelRuntime(
      definition: definition,
      assetPath: loadResult.assetPath,
      spawnedComponents: spawned,
      tiledComponent: tiled,
      puzzleRuntime: puzzleResult.runtime,
      puzzleMarkers: puzzleResult.markers,
      interactionSystem: interactionSystem,
    );
  }

  PlaceholderPlayer _spawnPlayer({
    required EchoWorld world,
    required BootstrapContext context,
    required LevelDefinition definition,
  }) {
    final spawn = definition.playerSpawn!;
    final feet = spawn.feetPosition;

    final player = PlaceholderPlayer(
      position: Vector2(
        feet.x,
        feet.y - PlaceholderPlayer.visualHeight / 2,
      ),
      inputRouter: context.game.inputRouter,
      images: context.game.images,
      debugConfig: debugConfig,
    );

    world.addToLayer(WorldLayerKind.entities, player);
    world.setPlayer(player);
    return player;
  }

  static String _assetDirectory(String assetPath) {
    final lastSlash = assetPath.lastIndexOf('/');
    if (lastSlash == -1) {
      return AssetPaths.levels;
    }
    return assetPath.substring(0, lastSlash + 1);
  }
}
