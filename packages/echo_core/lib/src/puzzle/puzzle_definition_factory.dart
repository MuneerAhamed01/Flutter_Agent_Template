import 'package:echo_core/src/puzzle/puzzle_action.dart';
import 'package:echo_core/src/puzzle/puzzle_condition.dart';
import 'package:echo_core/src/puzzle/puzzle_event_type.dart';
import 'package:echo_core/src/puzzle/puzzle_graph.dart';
import 'package:echo_core/src/puzzle/puzzle_id.dart';
import 'package:echo_core/src/puzzle/puzzle_link.dart';
import 'package:echo_core/src/puzzle/puzzle_node_definition.dart';
import 'package:echo_core/src/puzzle/puzzle_rule.dart';

/// Builds [PuzzleDefinition] instances and graph wiring from Tiled node data.
abstract final class PuzzleDefinitionFactory {
  /// Groups [nodes] by [PuzzleNodeDefinition.puzzleId] and builds graphs.
  static List<PuzzleDefinition> fromNodes(List<PuzzleNodeDefinition> nodes) {
    final grouped = <String, List<PuzzleNodeDefinition>>{};
    for (final node in nodes) {
      grouped.putIfAbsent(node.puzzleId.value, () => []).add(node);
    }

    return grouped.entries
        .map(
          (entry) {
            final nodeList = List<PuzzleNodeDefinition>.unmodifiable(entry.value);
            final graph = PuzzleGraph.fromNodes(nodeList);
            return PuzzleDefinition(
              id: PuzzleId(entry.key),
              nodes: nodeList,
              graph: graph,
              rules: _graphPropagationRules(graph),
            );
          },
        )
        .toList();
  }

  /// Auto-wires graph edges as propagation rules — framework only, no gameplay logic.
  static List<PuzzleRule> _graphPropagationRules(PuzzleGraph graph) {
    final rules = <PuzzleRule>[];
    for (final edge in graph.edges) {
      for (final targetId in edge.targetNodeIds) {
        rules.add(
          PuzzleRule(
            id: 'graph_${edge.sourceNodeId}_${edge.triggerEvent.name}_$targetId',
            condition: PuzzleCondition(
              listenEvent: edge.triggerEvent,
              sourceNodeId: edge.sourceNodeId,
            ),
            action: PuzzleAction(
              kind: PuzzleActionKind.emitEvent,
              targetNodeId: targetId,
              emitEventType: edge.forwardEvent ?? PuzzleEventType.triggered,
            ),
          ),
        );
      }
    }
    return rules;
  }

  /// Extracts [PuzzleLink] list for debug visualization.
  static List<PuzzleLink> linksFor(PuzzleDefinition definition) {
    return definition.graph.edges
        .map(
          (edge) => PuzzleLink(
            sourceNodeId: edge.sourceNodeId,
            targetNodeIds: edge.targetNodeIds,
            eventType: edge.triggerEvent,
            triggerId: edge.triggerId ?? '',
          ),
        )
        .toList();
  }
}
