import 'package:echo_core/echo_core.dart';
import 'package:flutter/services.dart';

/// Loads and validates Tiled level files from Flutter assets.
///
/// Produces a [LevelLoadResult] containing the domain [LevelDefinition] and
/// raw TMX contents for rendering. Does not mutate the runtime world.
class LevelLoader {
  LevelLoader({AssetBundle? bundle}) : _bundle = bundle ?? rootBundle;

  final AssetBundle _bundle;

  /// Loads [assetPath] relative to [AssetPaths.levels] unless absolute.
  Future<LevelLoadResult> load(String assetPath) async {
    final resolvedPath = assetPath.startsWith('assets/')
        ? assetPath
        : AssetPaths.level(assetPath);

    try {
      final tmxContents = await _bundle.loadString(resolvedPath);
      final fallbackId = _fallbackIdFromPath(assetPath);
      final definition = TmxLevelParser.parse(
        tmxContents,
        fallbackId: fallbackId,
      );
      LevelDefinitionValidator.validate(definition);

      return LevelLoadResult(
        definition: definition,
        tmxContents: tmxContents,
        assetPath: resolvedPath,
      );
    } on LevelLoadException {
      rethrow;
    } on Object catch (error) {
      throw LevelLoadException(
        'Failed to load level asset "$resolvedPath".',
        cause: error,
      );
    }
  }

  static String _fallbackIdFromPath(String assetPath) {
    final fileName = assetPath.split('/').last;
    if (fileName.endsWith('.tmx')) {
      return fileName.substring(0, fileName.length - 4);
    }
    return fileName;
  }
}

/// Successful output from [LevelLoader.load].
class LevelLoadResult {
  const LevelLoadResult({
    required this.definition,
    required this.tmxContents,
    required this.assetPath,
  });

  final LevelDefinition definition;
  final String tmxContents;
  final String assetPath;
}
