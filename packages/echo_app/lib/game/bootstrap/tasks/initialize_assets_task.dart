import 'package:echo_app/game/bootstrap/bootstrap_context.dart';
import 'package:echo_app/game/bootstrap/bootstrap_task.dart';
import 'package:echo_core/echo_core.dart';

/// Loads all registered asset categories via [BootstrapContext.assetLoader].
class InitializeAssetsTask extends BootstrapTask {
  @override
  String get name => 'initialize_assets';

  @override
  Future<void> run(BootstrapContext context) {
    context.assetLoader.images.registerPreload(AssetPaths.playerPlaceholder);
    context.assetLoader.images.registerPreload(AssetPaths.prototypeTileset);
    return context.assetLoader.loadAll();
  }
}
