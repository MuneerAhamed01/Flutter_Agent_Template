/// Canonical Tiled layer and object-group names used by the level pipeline.
///
/// Authors must use these names in `.tmx` files so the parser and builder can
/// route content to the correct runtime layers without hardcoded level logic.
abstract final class LevelLayerNames {
  static const background = 'background';
  static const environment = 'environment';
  static const foreground = 'foreground';
  static const collision = 'collision';
  static const spawns = 'spawns';
  static const interactive = 'interactive';

  /// Tile layers rendered into the world.
  static const tileLayers = {background, environment, foreground};

  /// Object groups consumed as data (not rendered by flame_tiled).
  static const dataObjectGroups = {collision, spawns, interactive};
}
