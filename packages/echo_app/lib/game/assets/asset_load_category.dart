/// A single asset category that can be loaded during game bootstrap.
abstract class AssetLoadCategory {
  /// Human-readable category name for logging and error messages.
  String get name;

  /// Loads assets for this category.
  ///
  /// Implementations should use [AssetPaths] prefixes from `echo_core`.
  Future<void> load();
}
