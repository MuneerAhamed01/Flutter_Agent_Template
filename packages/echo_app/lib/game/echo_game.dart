import 'dart:developer' as developer;

import 'package:echo_app/game/bootstrap/bootstrap_context.dart';
import 'package:echo_app/game/bootstrap/bootstrap_result.dart';
import 'package:echo_app/game/bootstrap/game_bootstrap.dart';
import 'package:echo_app/game/camera/echo_camera_config.dart';
import 'package:echo_app/game/input/input_router.dart';
import 'package:echo_app/game/level/level_debug_config.dart';
import 'package:echo_app/game/level/level_manager.dart';
import 'package:echo_app/game/player/player_debug_config.dart';
import 'package:echo_app/game/puzzle/puzzle_debug_config.dart';
import 'package:echo_app/game/world/echo_world.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';

/// Root [FlameGame] for ECHO.
///
/// Runs a structured bootstrap pipeline on [onLoad] to prepare assets,
/// camera, viewport, and world for future gameplay systems.
class EchoGame extends FlameGame<EchoWorld> with HasCollisionDetection {
  EchoGame({
    GameBootstrap? bootstrap,
    EchoWorld? world,
    InputRouter? inputRouter,
    LevelManager? levelManager,
    PlayerDebugConfig? playerDebugConfig,
    LevelDebugConfig? levelDebugConfig,
    PuzzleDebugConfig? puzzleDebugConfig,
  }) : _bootstrap = bootstrap ?? GameBootstrap.defaultBootstrap(),
       inputRouter = inputRouter ?? InputRouter(),
       levelManager =
           levelManager ??
           LevelManager(
             debugConfig:
                 playerDebugConfig ?? PlayerDebugConfig.prototype(),
             levelDebugConfig:
                 levelDebugConfig ?? LevelDebugConfig.prototype(),
             puzzleDebugConfig:
                 puzzleDebugConfig ?? PuzzleDebugConfig.prototype(),
           ),
       super(
         world: world ?? EchoWorld(),
         camera: EchoCameraConfig.create(),
       );

  final GameBootstrap _bootstrap;
  final InputRouter inputRouter;
  final LevelManager levelManager;
  BootstrapResult? _bootstrapResult;

  /// The result of the most recent bootstrap run, if [onLoad] has completed.
  BootstrapResult? get bootstrapResult => _bootstrapResult;

  /// Whether bootstrap completed successfully.
  bool get isBootstrapComplete => _bootstrapResult?.isSuccess ?? false;

  @override
  Color backgroundColor() => const Color(0xFF000000);

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    await add(inputRouter);
    _bootstrapResult = await _bootstrap.run(BootstrapContext(game: this));
    if (_bootstrapResult case BootstrapFailure(:final taskName, :final error)) {
      developer.log(
        'Game bootstrap failed at $taskName: $error',
        name: 'EchoGame',
        error: error,
      );
    }
  }
}
