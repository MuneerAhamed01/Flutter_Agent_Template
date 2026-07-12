import 'package:echo_core/src/puzzle/interaction_kind.dart';
import 'package:echo_core/src/puzzle/interaction_request.dart';
import 'package:echo_core/src/puzzle/puzzle_action.dart';
import 'package:echo_core/src/puzzle/puzzle_event.dart';
import 'package:echo_core/src/puzzle/puzzle_event_bus.dart';
import 'package:echo_core/src/puzzle/puzzle_event_type.dart';
import 'package:echo_core/src/puzzle/puzzle_node_definition.dart';
import 'package:echo_core/src/puzzle/puzzle_node_state.dart';
import 'package:echo_core/src/puzzle/puzzle_phase.dart';

/// Pure-domain puzzle controller — state, events, rules, and lifecycle.
///
/// Rendering observes this controller; it never owns puzzle state.
class PuzzleController {
  PuzzleController({
    required this.definition,
    PuzzleEventBus? eventBus,
  }) : eventBus = eventBus ?? PuzzleEventBus();

  final PuzzleDefinition definition;
  final PuzzleEventBus eventBus;

  PuzzlePhase phase = PuzzlePhase.created;
  final Map<int, PuzzleNodeState> nodeStates = {};
  bool _isOn = false;

  /// Initializes node states and wires the rule engine.
  void initialize() {
    nodeStates.clear();
    for (final node in definition.nodes) {
      nodeStates[node.id] = node.initialState;
    }
    _wireRuleEngine();
    phase = PuzzlePhase.initialized;
    phase = PuzzlePhase.waiting;
  }

  /// Marks the puzzle as actively simulating.
  void start() {
    if (phase == PuzzlePhase.disposed) {
      return;
    }
    phase = PuzzlePhase.running;
  }

  /// Handles a player or trigger interaction through the generic contract.
  void handleInteraction(InteractionRequest request) {
    if (phase != PuzzlePhase.running && phase != PuzzlePhase.waiting) {
      return;
    }
    if (phase == PuzzlePhase.waiting) {
      start();
    }

    final node = definition.nodeById(request.targetNodeId);
    if (node == null) {
      return;
    }

    final event = _eventForInteraction(node, request);
    if (event != null) {
      eventBus.publish(event);
    }
  }

  /// Publishes an event directly — used by tests and future scripted triggers.
  void publishEvent(PuzzleEvent event) {
    if (phase == PuzzlePhase.disposed) {
      return;
    }
    if (phase == PuzzlePhase.waiting) {
      start();
    }
    eventBus.publish(event);
  }

  /// Resets node states without disposing the puzzle.
  void reset() {
    phase = PuzzlePhase.resetting;
    for (final node in definition.nodes) {
      nodeStates[node.id] = node.initialState;
    }
    eventBus.clearHistory();
    eventBus.publish(
      const PuzzleEvent(
        type: PuzzleEventType.reset,
        sourceNodeId: 0,
      ),
    );
    phase = PuzzlePhase.waiting;
  }

  void dispose() {
    phase = PuzzlePhase.disposed;
    nodeStates.clear();
    if (_isOn) {
      eventBus.reset();
      _isOn = false;
    }
  }

  PuzzleNodeState stateOf(int nodeId) =>
      nodeStates[nodeId] ?? PuzzleNodeState.disabled;

  void _wireRuleEngine() {
    if (_isOn) {
      return;
    }
    eventBus.subscribeAll(_processEvent);
    _isOn = true;
  }

  void _processEvent(PuzzleEvent event) {
    if (phase == PuzzlePhase.disposed || phase == PuzzlePhase.solved) {
      return;
    }

    for (final rule in definition.rules) {
      final nodeState = rule.action.targetNodeId != null
          ? stateOf(rule.action.targetNodeId!)
          : null;
      if (!rule.matches(event, nodeState)) {
        continue;
      }
      _executeAction(rule.action, event);
    }
  }

  void _executeAction(PuzzleAction action, PuzzleEvent event) {
    switch (action.kind) {
      case PuzzleActionKind.emitEvent:
        final emitType = action.emitEventType ?? PuzzleEventType.stateChanged;
        final targetId = action.targetNodeId ?? event.targetNodeId;
        if (targetId == null) {
          return;
        }
        eventBus.publish(
          PuzzleEvent(
            type: emitType,
            sourceNodeId: event.sourceNodeId,
            targetNodeId: targetId,
            triggerId: event.triggerId,
          ),
        );
      case PuzzleActionKind.setNodeState:
        final targetId = action.targetNodeId;
        final newState = action.newState;
        if (targetId == null || newState == null) {
          return;
        }
        _setNodeState(targetId, newState, event.sourceNodeId);
      case PuzzleActionKind.completePuzzle:
        phase = PuzzlePhase.solved;
        eventBus.publish(
          PuzzleEvent(
            type: PuzzleEventType.puzzleCompleted,
            sourceNodeId: event.sourceNodeId,
          ),
        );
    }
  }

  void _setNodeState(int nodeId, PuzzleNodeState newState, int sourceNodeId) {
    nodeStates[nodeId] = newState;
    eventBus.publish(
      PuzzleEvent(
        type: PuzzleEventType.stateChanged,
        sourceNodeId: sourceNodeId,
        targetNodeId: nodeId,
        payload: {'state': newState.name},
      ),
    );
  }

  PuzzleEvent? _eventForInteraction(
    PuzzleNodeDefinition node,
    InteractionRequest request,
  ) {
    return switch (request.kind) {
      InteractionKind.activate when node.capabilities.supportsActivate =>
        PuzzleEvent(
          type: PuzzleEventType.activated,
          sourceNodeId: node.id,
          triggerId: node.triggerId,
        ),
      InteractionKind.enter when node.capabilities.supportsEnter =>
        PuzzleEvent(
          type: PuzzleEventType.triggered,
          sourceNodeId: node.id,
          triggerId: node.triggerId,
        ),
      InteractionKind.exit when node.capabilities.supportsExit =>
        PuzzleEvent(
          type: PuzzleEventType.deactivated,
          sourceNodeId: node.id,
          triggerId: node.triggerId,
        ),
      _ => null,
    };
  }
}
