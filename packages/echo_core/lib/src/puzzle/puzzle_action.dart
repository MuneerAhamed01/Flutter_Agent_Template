import 'package:echo_core/src/puzzle/puzzle_event_type.dart';
import 'package:echo_core/src/puzzle/puzzle_node_state.dart';

/// Action executed when a puzzle condition matches.
enum PuzzleActionKind {
  emitEvent,
  setNodeState,
  completePuzzle,
}

/// Describes what happens when a rule's condition matches.
class PuzzleAction {
  const PuzzleAction({
    required this.kind,
    this.targetNodeId,
    this.newState,
    this.emitEventType,
  });

  final PuzzleActionKind kind;
  final int? targetNodeId;
  final PuzzleNodeState? newState;
  final PuzzleEventType? emitEventType;
}
