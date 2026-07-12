import 'package:echo_app/game/entities/components/rectangle_entity_visual.dart';
import 'package:echo_core/echo_core.dart';
import 'package:flame/components.dart';
import 'package:flutter/painting.dart';

/// Debug-only marker for a registered puzzle node — not a gameplay object.
///
/// Observes [PuzzleController] state for visualization; puzzle state lives in core.
class PuzzleNodeDebugMarker extends PositionComponent with HasPaint {
  PuzzleNodeDebugMarker({
    required this.definition,
    required this.controller,
  }) : super(
         position: Vector2(definition.center.x, definition.center.y),
         size: Vector2(definition.width, definition.height),
         anchor: Anchor.center,
       );

  final PuzzleNodeDefinition definition;
  final PuzzleController controller;

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    add(
      RectangleEntityVisual(
        size: size,
        color: const Color(0x6642A5F5),
        anchor: Anchor.center,
      ),
    );
    controller.eventBus.subscribe(
      PuzzleEventType.stateChanged,
      _onStateChanged,
    );
    controller.eventBus.subscribeAll(_onAnyEvent);
    _updateOpacity();
  }

  void _onStateChanged(PuzzleEvent event) {
    if (event.targetNodeId == definition.id) {
      _updateOpacity();
    }
  }

  void _onAnyEvent(PuzzleEvent event) {
    if (event.sourceNodeId == definition.id ||
        event.targetNodeId == definition.id) {
      _updateOpacity();
    }
  }

  void _updateOpacity() {
    final state = controller.stateOf(definition.id);
    opacity = switch (state) {
      PuzzleNodeState.disabled => 0.25,
      PuzzleNodeState.solved => 0.9,
      PuzzleNodeState.failed => 0.4,
      _ => 0.55,
    };
  }

  double get interactionRadius => definition.interactionRadius;

  bool isInRange(Vector2 actorPosition) {
    return position.distanceTo(actorPosition) <= interactionRadius;
  }
}
