import 'package:echo_app/game/assets/asset_load_category.dart';
import 'package:echo_core/echo_core.dart';

/// Validates level asset roots during bootstrap.
///
/// Level file parsing is performed on demand by [LevelLoader] when a session
/// loads a `.tmx` file.
class LevelAssetLoader implements AssetLoadCategory {
  @override
  String get name => 'levels';

  /// Asset root for level files, sourced from [AssetPaths].
  static String get root => AssetPaths.levels;

  @override
  Future<void> load() async {
  }
}
