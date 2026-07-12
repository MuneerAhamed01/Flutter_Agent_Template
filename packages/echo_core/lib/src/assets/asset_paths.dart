/// Canonical asset directory paths consumed by [echo_app].
///
/// Register each root in `packages/echo_app/pubspec.yaml` when adding a new
/// category. Individual files are loaded via these prefixes in later phases.
abstract final class AssetPaths {
  /// Sprites, tilesets, backgrounds, and UI textures.
  static const images = 'assets/images/';

  /// Music and sound effects (Flame Audio in a later phase).
  static const audio = 'assets/audio/';

  /// Tiled map exports and level data.
  static const levels = 'assets/levels/';

  /// Relative path for the player placeholder sprite (under [images]).
  ///
  /// Register in [ImageAssetLoader] when the asset file is added. Until then,
  /// entities may use [RectangleEntityVisual] without loading this path.
  static const playerPlaceholder = 'player/placeholder.png';

  /// Default prototype level TMX (under [levels]).
  static const prototypeLevel = 'prototype_level.tmx';

  /// Prototype level tileset image (under [images], relative to Flame [Images]).
  static const prototypeTileset = 'levels/prototype_tileset.png';

  /// Resolves a path relative to [levels].
  static String level(String relativePath) => '$levels$relativePath';

  /// Resolves a path relative to [images].
  static String image(String relativePath) => '$images$relativePath';

  /// All registered asset roots for validation and tooling.
  static const List<String> roots = [images, audio, levels];
}
