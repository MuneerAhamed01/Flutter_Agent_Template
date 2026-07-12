import 'package:echo_app/game/bootstrap/bootstrap_context.dart';
import 'package:echo_app/game/bootstrap/bootstrap_task.dart';
import 'package:echo_app/game/camera/echo_camera_config.dart';

/// Applies explicit camera and viewfinder configuration.
class ConfigureCameraTask extends BootstrapTask {
  @override
  String get name => 'configure_camera';

  @override
  Future<void> run(BootstrapContext context) async {
    EchoCameraConfig.applyDefaults(context.game.camera);
  }
}
