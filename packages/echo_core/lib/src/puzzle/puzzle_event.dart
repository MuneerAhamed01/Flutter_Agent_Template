import 'package:echo_core/src/puzzle/puzzle_event_type.dart';

/// Immutable puzzle event passed through the event bus.
class PuzzleEvent {
  const PuzzleEvent({
    required this.type,
    required this.sourceNodeId,
    this.targetNodeId,
    this.triggerId = '',
    this.payload = const {},
  });

  final PuzzleEventType type;
  final int sourceNodeId;
  final int? targetNodeId;
  final String triggerId;
  final Map<String, dynamic> payload;
}
