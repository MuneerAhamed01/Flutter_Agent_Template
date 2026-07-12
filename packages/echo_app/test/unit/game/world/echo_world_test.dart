import 'package:echo_app/game/bootstrap/bootstrap_context.dart';
import 'package:echo_app/game/camera/behaviors/dead_zone_follow_behavior.dart';
import 'package:echo_app/game/camera/echo_camera_controller.dart';
import 'package:echo_app/game/echo_game.dart';
import 'package:echo_app/game/entities/player/placeholder_player.dart';
import 'package:echo_app/game/level/level_debug_config.dart';
import 'package:echo_app/game/player/player_debug_config.dart';
import 'package:echo_app/game/puzzle/puzzle_debug_config.dart';
import 'package:echo_app/game/world/echo_world.dart';
import 'package:echo_app/game/world/echo_world_initializer.dart';
import 'package:echo_app/game/world/world_layer_kind.dart';
import 'package:flame/components.dart';
import 'package:flutter_test/flutter_test.dart';

DeadZoneFollowBehavior? _deadZoneBehavior(CameraComponent camera) {
  return camera.viewfinder.children
      .whereType<DeadZoneFollowBehavior>()
      .firstOrNull;
}

EchoGame createTestGame() => EchoGame(
  playerDebugConfig: PlayerDebugConfig.disabled,
  levelDebugConfig: LevelDebugConfig.disabled,
  puzzleDebugConfig: PuzzleDebugConfig.disabled,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('EchoWorld', () {
    test('is the typed world on EchoGame', () {
      final game = createTestGame();
      expect(game.world, isA<EchoWorld>());
    });

    test('buildRuntime creates all layers', () async {
      final game = createTestGame();
      await game.onLoad();

      final world = game.world;
      expect(world.isRuntimeReady, isTrue);
      expect(world.layers, hasLength(WorldLayerKind.values.length));

      for (final kind in WorldLayerKind.values) {
        expect(world.layer(kind).kind, kind);
      }
    });

    test('buildRuntime spawns placeholder player in entities layer', () async {
      final game = createTestGame();
      await game.onLoad();

      final world = game.world;
      final player = world.player;

      expect(player, isNotNull);
      expect(player, isA<PlaceholderPlayer>());
      expect(world.layer(WorldLayerKind.entities).children, contains(player));
    });

    test('addToLayer routes components to the correct layer', () async {
      final game = createTestGame();
      await game.onLoad();

      final marker = PositionComponent();
      game.world.addToLayer(WorldLayerKind.environment, marker);

      expect(
        game.world.layer(WorldLayerKind.environment).children,
        contains(marker),
      );
    });
  });

  group('EchoWorldInitializer', () {
    test('connects dead-zone camera follow to the player', () async {
      final game = createTestGame();
      await game.onLoad();

      final behavior = _deadZoneBehavior(game.camera);
      expect(behavior, isNotNull);
    });

    test('is idempotent when buildRuntime already ran via bootstrap', () async {
      final game = createTestGame();
      await game.onLoad();

      final context = BootstrapContext(game: game);
      await EchoWorldInitializer.initialize(game.world, context);

      expect(game.world.isRuntimeReady, isTrue);
      expect(game.world.player, isNotNull);
    });
  });

  group('EchoCameraController', () {
    test('followTarget adds dead-zone follow behavior', () async {
      final game = createTestGame();
      await game.onLoad();

      final target = PositionComponent();
      EchoCameraController.followTarget(game.camera, target);

      expect(_deadZoneBehavior(game.camera), isNotNull);
    });
  });
}
