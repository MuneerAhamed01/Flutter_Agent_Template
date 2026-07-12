import 'package:echo_app/game/world/world_layer.dart';
import 'package:echo_app/game/world/world_layer_kind.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('WorldLayer', () {
    test('priority matches layer kind render order', () {
      final background = WorldLayer(WorldLayerKind.background);
      final foreground = WorldLayer(WorldLayerKind.foreground);
      final debug = WorldLayer(WorldLayerKind.debug);

      expect(background.priority, lessThan(foreground.priority));
      expect(foreground.priority, lessThan(debug.priority));
    });

    test('exposes kind', () {
      final layer = WorldLayer(WorldLayerKind.entities);
      expect(layer.kind, WorldLayerKind.entities);
    });
  });
}
