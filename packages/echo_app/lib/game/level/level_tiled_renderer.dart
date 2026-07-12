import 'package:echo_app/game/echo_game.dart';
import 'package:echo_core/echo_core.dart';
import 'package:flame/components.dart';
import 'package:flame_tiled/flame_tiled.dart';

/// Creates [TiledComponent] instances from loaded level data.
///
/// Isolated from [LevelBuilder] so rendering can evolve independently of
/// collision and spawn construction.
abstract final class LevelTiledRenderer {
  /// Returns a [TiledComponent] when the map defines renderable tile layers.
  static Future<TiledComponent<EchoGame>?> createComponent({
    required EchoGame game,
    required String tmxContents,
    required LevelDefinition definition,
    required String assetPrefix,
  }) async {
    if (definition.tileLayerNames.isEmpty) {
      return null;
    }

    final tileSize = Vector2(
      definition.tileWidth.toDouble(),
      definition.tileHeight.toDouble(),
    );

    final renderable = await RenderableTiledMap.fromString(
      tmxContents,
      tileSize,
      prefix: assetPrefix,
      images: game.images,
    );

    return TiledComponent(
      renderable,
      priority: 0,
    );
  }
}
