import 'package:echo_app/game/bootstrap/bootstrap_context.dart';
import 'package:echo_app/game/bootstrap/game_bootstrap.dart';
import 'package:echo_app/game/echo_game.dart';
import 'package:echo_app/game/level/level_debug_config.dart';
import 'package:echo_app/game/level/level_lifecycle_phase.dart';
import 'package:echo_app/game/level/level_loader.dart';
import 'package:echo_app/game/level/level_session.dart';
import 'package:echo_app/game/player/player_debug_config.dart';
import 'package:echo_app/game/puzzle/puzzle_debug_config.dart';
import 'package:echo_core/echo_core.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('LevelLoader', () {
    test('loads prototype level from assets', () async {
      final loader = LevelLoader();
      final result = await loader.load(AssetPaths.prototypeLevel);

      expect(result.definition.id.value, 'prototype');
      expect(result.definition.playerSpawn, isNotNull);
      expect(result.definition.collisionShapes, isNotEmpty);
      expect(result.definition.puzzleNodes, isNotEmpty);
      expect(result.tmxContents, contains('<map'));
    });
  });

  group('LevelSession lifecycle', () {
    test('progresses through load, build, enter, dispose', () async {
      final game = EchoGame(
        bootstrap: GameBootstrap(tasks: []),
        playerDebugConfig: PlayerDebugConfig.disabled,
        levelDebugConfig: LevelDebugConfig.disabled,
        puzzleDebugConfig: PuzzleDebugConfig.disabled,
      );
      await game.onLoad();
      await game.world.ensureLayers();

      final session = LevelSession();
      expect(session.phase, LevelLifecyclePhase.unloaded);

      await session.load(AssetPaths.prototypeLevel);
      expect(session.phase, LevelLifecyclePhase.loaded);

      final context = BootstrapContext(game: game);
      await session.build(world: game.world, context: context);
      expect(session.phase, LevelLifecyclePhase.built);
      expect(game.world.player, isNotNull);

      await session.enter();
      expect(session.phase, LevelLifecyclePhase.active);

      await session.exit();
      expect(session.phase, LevelLifecyclePhase.exiting);

      await session.dispose(world: game.world);
      expect(session.phase, LevelLifecyclePhase.disposed);
      expect(game.world.player, isNull);
    });
  });

  group('LevelManager', () {
    test('loadBuildAndEnter loads prototype and spawns player', () async {
      final game = EchoGame(
        bootstrap: GameBootstrap(tasks: []),
        playerDebugConfig: PlayerDebugConfig.disabled,
        levelDebugConfig: LevelDebugConfig.disabled,
        puzzleDebugConfig: PuzzleDebugConfig.disabled,
      );
      await game.onLoad();
      await game.world.ensureLayers();

      final context = BootstrapContext(game: game);
      final runtime = await game.levelManager.loadBuildAndEnter(
        world: game.world,
        context: context,
        assetPath: AssetPaths.prototypeLevel,
      );

      expect(runtime.definition.id.value, 'prototype');
      expect(game.world.player, isNotNull);
      expect(game.levelManager.phase, LevelLifecyclePhase.active);
      expect(runtime.definition.cameraBounds.width, 1920);
    });
  });
}
