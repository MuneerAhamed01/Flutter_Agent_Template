import 'package:echo_core/src/puzzle/interaction_kind.dart';

/// Normalized interaction request from any actor (player, trigger, script).
class InteractionRequest {
  const InteractionRequest({
    required this.kind,
    required this.actorId,
    required this.targetNodeId,
  });

  final InteractionKind kind;
  final String actorId;
  final int targetNodeId;
}
