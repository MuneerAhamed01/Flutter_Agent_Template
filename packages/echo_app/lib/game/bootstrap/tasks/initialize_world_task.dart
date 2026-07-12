import 'package:echo_app/game/bootstrap/bootstrap_context.dart';
import 'package:echo_app/game/bootstrap/bootstrap_task.dart';
import 'package:echo_app/game/world/echo_world_initializer.dart';

/// Builds the runtime world hierarchy after assets and camera are ready.
class InitializeWorldTask extends BootstrapTask {
  @override
  String get name => 'initialize_world';

  @override
  Future<void> run(BootstrapContext context) async {
    await EchoWorldInitializer.initialize(context.game.world, context);
  }
}
