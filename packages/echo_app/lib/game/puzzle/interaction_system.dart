import 'package:echo_app/game/echo_game.dart';
import 'package:echo_app/game/input/input_router.dart';
import 'package:echo_app/game/puzzle/components/puzzle_node_debug_marker.dart';
import 'package:echo_core/echo_core.dart';
import 'package:flame/components.dart';

/// Routes player interactions to puzzle nodes through the generic contract.
class InteractionSystem extends Component with HasGameReference<EchoGame> {
  InteractionSystem({
    required this.inputRouter,
    required this.runtime,
    required this.markers,
    this.actorId = 'player',
  });

  final InputRouter inputRouter;
  final PuzzleRuntime runtime;
  final List<PuzzleNodeDebugMarker> markers;
  final String actorId;

  final Set<int> _occupiedZones = {};

  @override
  void update(double dt) {
    super.update(dt);
    _updateZones();
    _handleActivateInput();
  }

  void _updateZones() {
    final player = game.world.player;
    if (player == null) {
      return;
    }

    for (final marker in markers) {
      final node = marker.definition;
      if (!node.capabilities.supportsEnter && !node.capabilities.supportsExit) {
        continue;
      }

      final inRange = marker.isInRange(player.position);
      final wasOccupied = _occupiedZones.contains(node.id);

      if (inRange && !wasOccupied && node.capabilities.supportsEnter) {
        _occupiedZones.add(node.id);
        runtime.handleInteraction(
          InteractionRequest(
            kind: InteractionKind.enter,
            actorId: actorId,
            targetNodeId: node.id,
          ),
        );
      } else if (!inRange && wasOccupied && node.capabilities.supportsExit) {
        _occupiedZones.remove(node.id);
        runtime.handleInteraction(
          InteractionRequest(
            kind: InteractionKind.exit,
            actorId: actorId,
            targetNodeId: node.id,
          ),
        );
      }
    }
  }

  void _handleActivateInput() {
    if (!inputRouter.intent.interactPressed) {
      return;
    }

    final player = game.world.player;
    if (player == null) {
      return;
    }

    PuzzleNodeDebugMarker? nearest;
    var nearestDistance = double.infinity;

    for (final marker in markers) {
      if (!marker.definition.capabilities.supportsActivate) {
        continue;
      }
      final distance = marker.position.distanceTo(player.position);
      if (distance <= marker.interactionRadius &&
          distance < nearestDistance) {
        nearest = marker;
        nearestDistance = distance;
      }
    }

    if (nearest == null) {
      return;
    }

    runtime.handleInteraction(
      InteractionRequest(
        kind: InteractionKind.activate,
        actorId: actorId,
        targetNodeId: nearest.definition.id,
      ),
    );
  }
}
