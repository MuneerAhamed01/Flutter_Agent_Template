import 'package:echo_app/game/bootstrap/bootstrap_context.dart';
import 'package:echo_app/game/camera/echo_camera_controller.dart';
import 'package:echo_app/game/camera/echo_camera_follow_config.dart';
import 'package:echo_app/game/level/level_debug_config.dart';
import 'package:echo_app/game/level/level_debug_overlay.dart';
import 'package:echo_app/game/level/level_lifecycle_phase.dart';
import 'package:echo_app/game/level/level_runtime.dart';
import 'package:echo_app/game/level/level_session.dart';
import 'package:echo_app/game/player/player_debug_config.dart';
import 'package:echo_app/game/player/player_debug_overlay.dart';
import 'package:echo_app/game/puzzle/puzzle_debug_config.dart';
import 'package:echo_app/game/puzzle/puzzle_debug_overlay.dart';
import 'package:echo_app/game/world/echo_world.dart';
import 'package:echo_app/game/world/world_layer_kind.dart';
import 'package:echo_core/echo_core.dart';

/// Coordinates the active [LevelSession] and camera wiring.
class LevelManager {
  LevelManager({
    LevelSession? session,
    this.debugConfig = PlayerDebugConfig.disabled,
    this.levelDebugConfig = LevelDebugConfig.disabled,
    this.puzzleDebugConfig = PuzzleDebugConfig.disabled,
  }) : _session = session ?? LevelSession();

  final LevelSession _session;
  final PlayerDebugConfig debugConfig;
  final LevelDebugConfig levelDebugConfig;
  final PuzzleDebugConfig puzzleDebugConfig;

  LevelSession get session => _session;
  LevelRuntime? get activeRuntime => _session.runtime;
  LevelDefinition? get activeDefinition => _session.definition;
  LevelLifecyclePhase get phase => _session.phase;

  /// Loads, builds, enters, and wires camera follow for [assetPath].
  Future<LevelRuntime> loadBuildAndEnter({
    required EchoWorld world,
    required BootstrapContext context,
    required String assetPath,
  }) async {
    if (_session.phase == LevelLifecyclePhase.active &&
        _session.runtime != null) {
      return _session.runtime!;
    }

    if (_session.phase != LevelLifecyclePhase.unloaded &&
        _session.phase != LevelLifecyclePhase.disposed) {
      await unload(world: world);
    }

    await _session.load(assetPath);
    final runtime = await _session.build(world: world, context: context);
    await _session.enter();
    await _wireCamera(context, runtime);
    await _wireDebugOverlays(world, runtime, context);
    return runtime;
  }

  /// Disposes the active level and clears world content.
  Future<void> unload({required EchoWorld world}) async {
    await _session.exit();
    world.clearDebugLayer();
    await _session.dispose(world: world);
  }

  /// Reloads the current or provided level asset.
  Future<LevelRuntime> reload({
    required EchoWorld world,
    required BootstrapContext context,
    required String assetPath,
  }) async {
    final runtime = await _session.reload(
      world: world,
      context: context,
      assetPath: assetPath,
    );
    await _wireCamera(context, runtime);
    await _wireDebugOverlays(world, runtime, context);
    return runtime;
  }

  Future<void> _wireCamera(
    BootstrapContext context,
    LevelRuntime runtime,
  ) async {
    final player = context.game.world.player;
    if (player == null) {
      return;
    }

    final bounds = runtime.definition.cameraBounds;
    EchoCameraController.followTarget(
      context.game.camera,
      player,
      config: EchoCameraFollowConfig.fromLevelBounds(bounds),
    );
  }

  Future<void> _wireDebugOverlays(
    EchoWorld world,
    LevelRuntime runtime,
    BootstrapContext context,
  ) async {
    final player = world.player;
    if (player == null) {
      return;
    }

    if (debugConfig.enabled) {
      world.addToLayer(
        WorldLayerKind.debug,
        PlayerDebugOverlay(
          player: player,
          config: debugConfig,
          cameraFollowConfig: EchoCameraFollowConfig.fromLevelBounds(
            runtime.definition.cameraBounds,
          ),
        ),
      );
    }

    if (levelDebugConfig.enabled) {
      world.addToLayer(
        WorldLayerKind.debug,
        LevelDebugOverlay(
          runtime: runtime,
          config: levelDebugConfig,
        ),
      );
    }

    final puzzleRuntime = runtime.puzzleRuntime;
    if (puzzleDebugConfig.enabled &&
        puzzleRuntime != null &&
        runtime.puzzleMarkers.isNotEmpty) {
      world.addToLayer(
        WorldLayerKind.debug,
        PuzzleDebugOverlay(
          runtime: puzzleRuntime,
          markers: runtime.puzzleMarkers,
          config: puzzleDebugConfig,
        ),
      );
    }
  }
}
