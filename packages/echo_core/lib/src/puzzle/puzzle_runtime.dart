import 'package:echo_core/src/puzzle/interaction_request.dart';
import 'package:echo_core/src/puzzle/puzzle_event.dart';
import 'package:echo_core/src/puzzle/puzzle_graph.dart';
import 'package:echo_core/src/puzzle/puzzle_node_definition.dart';
import 'package:echo_core/src/puzzle/puzzle_registry.dart';

/// Level-scoped puzzle runtime — registration, events, reset, and cleanup.
class PuzzleRuntime {
  PuzzleRuntime({PuzzleRegistry? registry}) : registry = registry ?? PuzzleRegistry();

  final PuzzleRegistry registry;

  /// Registers puzzle nodes parsed from a level definition.
  void registerNodes(List<PuzzleNodeDefinition> nodes) {
    registry.registerFromNodes(nodes);
  }

  /// Delivers an interaction to the owning puzzle controller.
  void handleInteraction(InteractionRequest request) {
    for (final controller in registry.controllers) {
      if (controller.definition.nodeById(request.targetNodeId) != null) {
        controller.handleInteraction(request);
        return;
      }
    }
  }

  /// Publishes an event to the controller that owns [sourceNodeId].
  void publishEvent(PuzzleEvent event) {
    for (final controller in registry.controllers) {
      if (controller.definition.nodeById(event.sourceNodeId) != null) {
        controller.publishEvent(event);
        return;
      }
    }
  }

  /// Returns the graph for a registered puzzle.
  PuzzleGraph? graphFor(String puzzleId) {
    return registry.controllerFor(puzzleId)?.definition.graph;
  }

  /// Resets all puzzles without rebuilding the level.
  void resetAll() => registry.resetAll();

  /// Cleans up when a level unloads.
  void dispose() => registry.disposeAll();
}
