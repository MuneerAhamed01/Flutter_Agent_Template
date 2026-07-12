import 'package:echo_core/src/puzzle/puzzle_action.dart';
import 'package:echo_core/src/puzzle/puzzle_condition.dart';
import 'package:echo_core/src/puzzle/puzzle_event.dart';
import 'package:echo_core/src/puzzle/puzzle_node_state.dart';

/// Data-driven rule: when a [condition] matches, execute [action].
class PuzzleRule {
  const PuzzleRule({
    required this.id,
    required this.condition,
    required this.action,
  });

  final String id;
  final PuzzleCondition condition;
  final PuzzleAction action;

  bool matches(PuzzleEvent event, PuzzleNodeState? nodeState) {
    return condition.matches(event, nodeState);
  }
}
