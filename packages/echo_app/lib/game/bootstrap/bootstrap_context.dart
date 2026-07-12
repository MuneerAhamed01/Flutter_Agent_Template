import 'package:echo_app/game/assets/echo_asset_loader.dart';
import 'package:echo_app/game/echo_game.dart';

/// Shared state passed to each [BootstrapTask] during startup.
class BootstrapContext {
  BootstrapContext({required this.game}) : assetLoader = EchoAssetLoader(game.images);

  final EchoGame game;
  final EchoAssetLoader assetLoader;
}
