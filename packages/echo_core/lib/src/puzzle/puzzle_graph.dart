import 'package:echo_core/src/puzzle/puzzle_event_type.dart';
import 'package:echo_core/src/puzzle/puzzle_node_definition.dart';

/// Directed edge in a puzzle graph: source node → event → target node(s).
class PuzzleGraphEdge {
  const PuzzleGraphEdge({
    required this.sourceNodeId,
    required this.targetNodeIds,
    required this.triggerEvent,
    this.forwardEvent,
    this.triggerId,
  });

  final int sourceNodeId;
  final List<int> targetNodeIds;
  final PuzzleEventType triggerEvent;
  final PuzzleEventType? forwardEvent;
  final String? triggerId;
}

/// Puzzle relationship graph supporting multiple inputs and outputs.
///
/// Conceptually: Node → Event → Graph → Target → Node
class PuzzleGraph {
  const PuzzleGraph({
    required this.nodes,
    required this.edges,
  });

  final Map<int, PuzzleNodeDefinition> nodes;
  final List<PuzzleGraphEdge> edges;

  /// Builds a graph from node definitions using `targetIds` metadata.
  factory PuzzleGraph.fromNodes(List<PuzzleNodeDefinition> nodes) {
    final nodeMap = {for (final node in nodes) node.id: node};
    final edges = <PuzzleGraphEdge>[];

    for (final node in nodes) {
      if (node.targetIds.isEmpty) {
        continue;
      }
      edges.add(
        PuzzleGraphEdge(
          sourceNodeId: node.id,
          targetNodeIds: List.unmodifiable(node.targetIds),
          triggerEvent: PuzzleEventType.activated,
          forwardEvent: PuzzleEventType.triggered,
          triggerId: node.triggerId,
        ),
      );
    }

    return PuzzleGraph(nodes: nodeMap, edges: List.unmodifiable(edges));
  }

  PuzzleNodeDefinition? nodeById(int nodeId) => nodes[nodeId];

  /// Returns target node IDs reachable from [sourceNodeId] for [eventType].
  List<int> targetsFor(int sourceNodeId, PuzzleEventType eventType) {
    final results = <int>[];
    for (final edge in edges) {
      if (edge.sourceNodeId == sourceNodeId && edge.triggerEvent == eventType) {
        results.addAll(edge.targetNodeIds);
      }
    }
    return results;
  }

  /// All edges where [nodeId] is a target (incoming connections).
  Iterable<PuzzleGraphEdge> incomingEdgesFor(int nodeId) sync* {
    for (final edge in edges) {
      if (edge.targetNodeIds.contains(nodeId)) {
        yield edge;
      }
    }
  }

  /// All edges where [nodeId] is a source (outgoing connections).
  Iterable<PuzzleGraphEdge> outgoingEdgesFor(int nodeId) sync* {
    for (final edge in edges) {
      if (edge.sourceNodeId == nodeId) {
        yield edge;
      }
    }
  }
}
