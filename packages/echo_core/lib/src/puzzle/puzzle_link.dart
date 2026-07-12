import 'package:echo_core/src/puzzle/puzzle_event_type.dart';

/// Explicit graph link for debug visualization.
class PuzzleLink {
  const PuzzleLink({
    required this.sourceNodeId,
    required this.targetNodeIds,
    required this.eventType,
    this.triggerId = '',
  });

  final int sourceNodeId;
  final List<int> targetNodeIds;
  final PuzzleEventType eventType;
  final String triggerId;
}
