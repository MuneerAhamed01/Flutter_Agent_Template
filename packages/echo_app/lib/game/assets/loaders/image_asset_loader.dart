import 'package:echo_app/game/assets/asset_load_category.dart';
import 'package:echo_core/echo_core.dart';
import 'package:flame/cache.dart';

/// Loads image assets into Flame's [Images] cache.
class ImageAssetLoader implements AssetLoadCategory {
  ImageAssetLoader(this._images);

  final Images _images;
  final List<String> _preloadPaths = [];

  @override
  String get name => 'images';

  /// Asset root for image files, sourced from [AssetPaths].
  static String get root => AssetPaths.images;

  /// Registers an individual image path (relative to [AssetPaths.images]) for
  /// preloading during bootstrap.
  ///
  /// Paths are stored as Flame [Images] cache keys (without the `assets/images/`
  /// prefix — Flame adds that automatically).
  void registerPreload(String relativePath) {
    _preloadPaths.add(relativePath);
  }

  @override
  Future<void> load() async {
    if (_preloadPaths.isEmpty) {
      return;
    }
    await _images.loadAll(_preloadPaths);
  }
}
