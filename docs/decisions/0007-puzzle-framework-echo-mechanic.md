# ADR 0007: Puzzle Framework and Interaction Architecture

**Status:** Accepted  
**Date:** 2026-07-12  
**Phase:** 2 — Foundation (Step 6)

## Context

Phase 2 Step 5 delivered a Tiled level pipeline with collision, spawns, and lifecycle management. Step 6 must introduce a reusable puzzle **framework** — not concrete puzzle objects or gameplay content. Future designers should author puzzle sequences in Tiled without new engine code.

Requirements:

- Modular puzzle domain: puzzle, node, state, event, action, condition, identifier
- Consistent lifecycle with reset without level rebuild
- Generic interaction contract — player never depends on concrete implementations
- Event-driven communication — no direct object references
- Puzzle graph supporting multiple inputs and outputs
- Tiled metadata parsing and registration pipeline only
- Debug visualization isolated from production
- Domain in `echo_core`; rendering in `echo_app`

Explicitly out of scope for Step 6: doors, levers, pressure plates, echo gameplay, moving platforms, hazards, UI, audio, save system.

## Decision

1. **Dual-package split** — Puzzle domain (`PuzzleController`, `PuzzleGraph`, `PuzzleEventBus`, `PuzzleRuntime`) in `echo_core`. Registration wiring, interaction routing, and debug markers in `echo_app`.

2. **Puzzle node model** — `PuzzleNodeDefinition` with opaque `objectType` string from Tiled. Interaction behavior declared via metadata (`interaction_activate`, `interaction_zone`) through `InteractionCapabilities` — not hardcoded per object type.

3. **Puzzle graph** — `PuzzleGraph.fromNodes()` builds edges from `targetIds` metadata. Conceptual flow: Node → Event → Graph → Target → Node. Supports multiple inputs/outputs via edge lists.

4. **Generic events** — `PuzzleEventType`: activated, deactivated, opened, closed, triggered, completed, reset, stateChanged, puzzleCompleted. No lever/door-specific event types in the framework.

5. **Condition + action rules** — `PuzzleCondition` evaluates events; `PuzzleAction` executes emitEvent, setNodeState, or completePuzzle. `PuzzleRule` composes both. Factory auto-generates graph propagation rules only.

6. **Lifecycle** — `created → initialized → waiting → running → solved → resetting → disposed`. `PuzzleRuntime.resetAll()` restores initial states without rebuilding the level.

7. **Interaction contract** — `InteractionRequest` with `InteractionKind` (activate, enter, exit), `actorId`, and `targetNodeId`. `InteractionSystem` routes by capabilities; `PuzzleController` maps to generic events.

8. **Tiled `interactive` object group** — Parser extracts `puzzle_id`, `object_id`, `trigger_id`, `target_id`/`targets`, `objectType`, `initial_state`, and custom properties into `PuzzleNodeDefinition`. No gameplay component instantiation — only registration + optional debug markers.

9. **PuzzleRuntime** — Level-scoped facade: register nodes, dispatch interactions/events, reset, dispose. Integrates with `LevelSession` lifecycle.

10. **Debug isolation** — `PuzzleNodeDebugMarker` and `PuzzleDebugOverlay` visualize nodes, graph links, states, and event flow. Disabled in tests and production by default.

## Rationale

### Why graph instead of direct references?

Tiled authors link nodes by ID. A graph model supports many-to-many relationships and keeps puzzle logic data-driven and testable without Flame.

### Why no concrete object types in Step 6?

Step 7 will implement interactive puzzle objects (lever, door, plate, etc.) as plugins on this framework. Building them in Step 6 would couple the engine to content before the architecture is stable.

### Why capabilities from metadata?

The interaction system must not branch on `if (kind == lever)`. Declaring `interaction_activate` in Tiled keeps the framework generic while allowing Step 7 objects to set the right flags.

## Consequences

**Positive**

- Clean extension point for Step 7 interactive objects
- Fully testable without rendering
- Tiled-authored puzzle graphs without Dart changes
- Reset/checkpoint-ready via `PuzzleRuntime`

**Negative**

- Prototype level shows debug markers only — no playable puzzle yet
- Graph auto-rules are propagation-only; complex logic needs explicit rules in Step 7+
- Authors must set interaction capability properties in Tiled

## Alternatives Considered

1. **Ship placeholder lever/door components in Step 6** — rejected; violates framework-only scope
2. **Parse TMX only in echo_app** — rejected; reduces testability
3. **Direct method calls between nodes** — rejected; tight coupling

## References

- [PHASE_2_STEP_6.md](../features/foundation/PHASE_2_STEP_6.md)
- [ADR 0006](0006-level-framework-tiled-integration.md)
