import 'package:echo_app/game/puzzle/components/puzzle_node_debug_marker.dart';
import 'package:echo_app/game/world/echo_world.dart';
import 'package:echo_app/game/world/world_layer_kind.dart';
import 'package:echo_core/echo_core.dart';

/// Registers puzzles from level data and optionally places debug markers.
class PuzzleBuilder {
  /// Registers nodes in [runtime] and creates debug markers when [debugMarkers] is true.
  PuzzleBuildResult build({
    required LevelDefinition definition,
    required EchoWorld world,
    required PuzzleRuntime runtime,
    bool debugMarkers = true,
  }) {
    runtime.registerNodes(definition.puzzleNodes);

    final markers = <PuzzleNodeDebugMarker>[];
    if (debugMarkers) {
      for (final puzzle in PuzzleDefinitionFactory.fromNodes(
        definition.puzzleNodes,
      )) {
        final controller = runtime.registry.controllerFor(puzzle.id.value)!;
        for (final node in puzzle.nodes) {
          final marker = PuzzleNodeDebugMarker(
            definition: node,
            controller: controller,
          );
          world.addToLayer(WorldLayerKind.interactive, marker);
          markers.add(marker);
        }
      }
    }

    runtime.registry.startAll();
    return PuzzleBuildResult(runtime: runtime, markers: markers);
  }
}

/// Output of [PuzzleBuilder.build].
class PuzzleBuildResult {
  const PuzzleBuildResult({
    required this.runtime,
    required this.markers,
  });

  final PuzzleRuntime runtime;
  final List<PuzzleNodeDebugMarker> markers;
}
