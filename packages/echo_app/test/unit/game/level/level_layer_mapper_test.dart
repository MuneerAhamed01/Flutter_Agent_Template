import 'package:echo_app/game/level/level_layer_mapper.dart';
import 'package:echo_app/game/world/world_layer_kind.dart';
import 'package:echo_core/echo_core.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('LevelLayerMapper', () {
    test('maps tiled layer names to world layers', () {
      expect(
        LevelLayerMapper.tileLayerToWorldLayer(LevelLayerNames.background),
        WorldLayerKind.background,
      );
      expect(
        LevelLayerMapper.tileLayerToWorldLayer(LevelLayerNames.environment),
        WorldLayerKind.environment,
      );
      expect(
        LevelLayerMapper.tileLayerToWorldLayer(LevelLayerNames.foreground),
        WorldLayerKind.foreground,
      );
      expect(LevelLayerMapper.tileLayerToWorldLayer('unknown'), isNull);
    });

    test('primaryTileLayer prefers first recognized name', () {
      expect(
        LevelLayerMapper.primaryTileLayer(['environment']),
        WorldLayerKind.environment,
      );
      expect(
        LevelLayerMapper.primaryTileLayer(['background', 'environment']),
        WorldLayerKind.background,
      );
      expect(
        LevelLayerMapper.primaryTileLayer([]),
        WorldLayerKind.environment,
      );
    });
  });
}
