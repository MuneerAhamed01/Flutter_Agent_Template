import 'package:echo_app/game/bootstrap/bootstrap_context.dart';
import 'package:echo_app/game/world/echo_world.dart';
import 'package:echo_core/echo_core.dart';

/// Orchestrates runtime world setup during bootstrap.
///
/// Keeps [EchoWorld] focused on composition while bootstrap owns startup order.
abstract final class EchoWorldInitializer {
  /// Ensures layers exist, loads the prototype level, and connects the camera.
  static Future<void> initialize(
    EchoWorld world,
    BootstrapContext context,
  ) async {
    await world.ensureLayers();
    await context.game.levelManager.loadBuildAndEnter(
      world: world,
      context: context,
      assetPath: AssetPaths.prototypeLevel,
    );
  }
}
