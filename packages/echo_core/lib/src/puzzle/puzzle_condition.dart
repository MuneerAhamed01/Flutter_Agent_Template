import 'package:echo_core/src/puzzle/puzzle_event.dart';
import 'package:echo_core/src/puzzle/puzzle_event_type.dart';
import 'package:echo_core/src/puzzle/puzzle_node_state.dart';

/// Evaluates whether a rule should fire for an incoming event.
class PuzzleCondition {
  const PuzzleCondition({
    required this.listenEvent,
    this.sourceNodeId,
    this.requiredNodeState,
  });

  final PuzzleEventType listenEvent;
  final int? sourceNodeId;
  final PuzzleNodeState? requiredNodeState;

  bool matches(PuzzleEvent event, PuzzleNodeState? nodeState) {
    if (event.type != listenEvent) {
      return false;
    }
    if (sourceNodeId != null && event.sourceNodeId != sourceNodeId) {
      return false;
    }
    if (requiredNodeState != null && nodeState != requiredNodeState) {
      return false;
    }
    return true;
  }
}
