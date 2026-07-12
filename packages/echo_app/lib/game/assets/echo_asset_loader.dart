import 'package:echo_app/game/assets/asset_load_category.dart';
import 'package:echo_app/game/assets/loaders/audio_asset_loader.dart';
import 'package:echo_app/game/assets/loaders/image_asset_loader.dart';
import 'package:echo_app/game/assets/loaders/level_asset_loader.dart';
import 'package:flame/cache.dart';

/// Coordinates loading of all registered asset categories.
class EchoAssetLoader {
  EchoAssetLoader(this._images, {List<AssetLoadCategory>? categories}) {
    _categories.addAll(categories ?? _defaultCategories());
  }

  final Images _images;
  final List<AssetLoadCategory> _categories = [];

  late final ImageAssetLoader images = _findCategory<ImageAssetLoader>();

  /// Registers an additional asset category for bootstrap loading.
  void register(AssetLoadCategory category) {
    _categories.add(category);
  }

  /// Loads all registered categories sequentially.
  ///
  /// Failures are rethrown with the category name for clear bootstrap errors.
  Future<void> loadAll() async {
    for (final category in _categories) {
      try {
        await category.load();
      } on Object catch (error) {
        throw AssetLoadException(category.name, error);
      }
    }
  }

  List<AssetLoadCategory> _defaultCategories() => [
    ImageAssetLoader(_images),
    AudioAssetLoader(),
    LevelAssetLoader(),
  ];

  T _findCategory<T extends AssetLoadCategory>() {
    return _categories.whereType<T>().first;
  }
}

/// Thrown when an asset category fails to load during bootstrap.
class AssetLoadException implements Exception {
  AssetLoadException(this.category, this.cause);

  final String category;
  final Object cause;

  @override
  String toString() => 'AssetLoadException($category): $cause';
}
