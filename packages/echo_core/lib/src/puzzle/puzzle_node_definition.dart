import 'package:echo_core/src/puzzle/interaction_capabilities.dart';
import 'package:echo_core/src/puzzle/puzzle_graph.dart';
import 'package:echo_core/src/puzzle/puzzle_id.dart';
import 'package:echo_core/src/puzzle/puzzle_node_state.dart';
import 'package:echo_core/src/puzzle/puzzle_rule.dart';

/// Definition of a single puzzle node authored in Tiled.
class PuzzleNodeDefinition {
  const PuzzleNodeDefinition({
    required this.id,
    required this.objectType,
    required this.x,
    required this.y,
    required this.width,
    required this.height,
    required this.puzzleId,
    this.name = '',
    this.triggerId = '',
    this.targetIds = const [],
    this.properties = const {},
    this.initialState = PuzzleNodeState.locked,
    InteractionCapabilities? capabilities,
  }) : capabilities = capabilities ?? InteractionCapabilities.none;

  final int id;
  final String objectType;
  final double x;
  final double y;
  final double width;
  final double height;
  final PuzzleId puzzleId;
  final String name;
  final String triggerId;
  final List<int> targetIds;
  final Map<String, String> properties;
  final PuzzleNodeState initialState;
  final InteractionCapabilities capabilities;

  /// Center anchor for debug placement.
  ({double x, double y}) get center => (
    x: x + width / 2,
    y: y + height / 2,
  );

  /// Interaction radius override from properties, or default from size.
  double get interactionRadius {
    final override = properties['interaction_radius'];
    if (override != null) {
      return double.tryParse(override) ?? _defaultRadius;
    }
    return _defaultRadius;
  }

  double get _defaultRadius =>
      (width > height ? width : height) * 0.75 + 16;
}

/// Definition of a puzzle group: nodes, graph, and optional explicit rules.
class PuzzleDefinition {
  const PuzzleDefinition({
    required this.id,
    required this.nodes,
    required this.graph,
    this.rules = const [],
  });

  final PuzzleId id;
  final List<PuzzleNodeDefinition> nodes;
  final PuzzleGraph graph;
  final List<PuzzleRule> rules;

  PuzzleNodeDefinition? nodeById(int nodeId) => graph.nodeById(nodeId);
}
