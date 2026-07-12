import 'package:echo_app/game/world/world_layer_kind.dart';
import 'package:echo_core/echo_core.dart';

/// Maps Tiled layer names to [WorldLayerKind] containers.
///
/// Keeps level authoring conventions in one place so [LevelBuilder] does not
/// hardcode per-level routing logic.
abstract final class LevelLayerMapper {
  /// Returns the world layer for a named Tiled tile layer, or null if unknown.
  static WorldLayerKind? tileLayerToWorldLayer(String tiledLayerName) {
    return switch (tiledLayerName) {
      LevelLayerNames.background => WorldLayerKind.background,
      LevelLayerNames.environment => WorldLayerKind.environment,
      LevelLayerNames.foreground => WorldLayerKind.foreground,
      _ => null,
    };
  }

  /// Primary render layer when a single [TiledComponent] contains all tile layers.
  ///
  /// Uses the first recognized tile layer name, defaulting to [environment].
  static WorldLayerKind primaryTileLayer(Iterable<String> tileLayerNames) {
    for (final name in tileLayerNames) {
      final mapped = tileLayerToWorldLayer(name);
      if (mapped != null) {
        return mapped;
      }
    }
    return WorldLayerKind.environment;
  }
}
