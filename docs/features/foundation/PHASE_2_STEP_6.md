# Phase 2, Step 6 — Puzzle Framework & Interaction Architecture

> **Status:** Complete  
> **Reference:** [ADR 0007](../../decisions/0007-puzzle-framework-echo-mechanic.md)

## Objective

Build the reusable, event-driven puzzle **framework** — not puzzles or concrete interactive objects. Every future interactive object in ECHO plugs into this architecture.

---

## Architecture Overview

```
Tiled interactive object group
        ↓
  TmxLevelParser (echo_core)
        ↓
  PuzzleNodeDefinition[]
        ↓
  PuzzleDefinitionFactory → PuzzleDefinition + PuzzleGraph + PuzzleRule[]
        ↓
  PuzzleRuntime.registerNodes()
        ↓
  InteractionSystem ← InputRouter (E/F interact)
        ↓
  InteractionRequest → PuzzleController.handleInteraction()
        ↓
  PuzzleEventBus → Condition/Action rules → state changes
        ↓
  (Step 7+) Interactive object components observe controller
```

---

## echo_core (Pure Dart)

| File | Responsibility |
|------|----------------|
| `puzzle/puzzle_id.dart` | Typed puzzle identifier |
| `puzzle/puzzle_phase.dart` | Lifecycle: created → initialized → waiting → running → solved → resetting → disposed |
| `puzzle/puzzle_node_state.dart` | locked, active, disabled, solved, failed, resetting |
| `puzzle/puzzle_node_definition.dart` | `PuzzleNodeDefinition`, `PuzzleDefinition` |
| `puzzle/puzzle_graph.dart` | `PuzzleGraph`, `PuzzleGraphEdge` — multi-input/output relationships |
| `puzzle/puzzle_event_type.dart` | Generic events: activated, triggered, completed, etc. |
| `puzzle/puzzle_event.dart` | Immutable event payload |
| `puzzle/puzzle_event_bus.dart` | Sync pub/sub with history |
| `puzzle/puzzle_condition.dart` | Event matching conditions |
| `puzzle/puzzle_action.dart` | emitEvent, setNodeState, completePuzzle |
| `puzzle/puzzle_rule.dart` | Condition + action composition |
| `puzzle/puzzle_link.dart` | Debug link metadata |
| `puzzle/puzzle_definition_factory.dart` | Groups by puzzle_id, builds graph rules |
| `puzzle/puzzle_controller.dart` | Pure-domain runtime per puzzle |
| `puzzle/puzzle_registry.dart` | Multiple controllers per level |
| `puzzle/puzzle_runtime.dart` | Level-scoped registration, dispatch, reset, dispose |
| `puzzle/interaction_kind.dart` | activate, enter, exit |
| `puzzle/interaction_request.dart` | Normalized interaction payload |
| `puzzle/interaction_capabilities.dart` | Metadata-driven interaction flags |

### Level integration

| File | Change |
|------|--------|
| `level/level_definition.dart` | `puzzleNodes` field |
| `level/level_layer_names.dart` | `interactive` in `dataObjectGroups` |
| `level/tmx_level_parser.dart` | Parses puzzle node metadata |

---

## echo_app (Registration + Debug Only)

| File | Responsibility |
|------|----------------|
| `puzzle/puzzle_builder.dart` | Registers runtime + optional debug markers |
| `puzzle/puzzle_manager.dart` | App-layer coordinator |
| `puzzle/interaction_system.dart` | Capability-driven interaction routing |
| `puzzle/puzzle_debug_config.dart` | Debug toggles |
| `puzzle/puzzle_debug_overlay.dart` | Nodes, graph links, state, event flow |
| `puzzle/components/puzzle_node_debug_marker.dart` | Debug-only node visualization |

**Not implemented in Step 6:** lever, door, plate, echo device, or any gameplay-specific components.

### Level integration

| File | Change |
|------|--------|
| `level/level_builder.dart` | Creates `PuzzleRuntime`, wires `InteractionSystem` |
| `level/level_runtime.dart` | Holds `puzzleRuntime`, `puzzleMarkers`, `resetPuzzles()` |
| `level/level_session.dart` | Disposes runtime on unload |
| `level/level_manager.dart` | Wires `PuzzleDebugOverlay` |

---

## Puzzle Lifecycle

```
Created → Initialized → Waiting → Running → Solved → Resetting → Waiting → Disposed
```

`LevelRuntime.resetPuzzles()` calls `PuzzleRuntime.resetAll()` — no level rebuild.

---

## Puzzle Graph

Edges are built from Tiled `targets` / `target_id` metadata:

```
Source Node (activated)
        ↓
  PuzzleGraph edge
        ↓
Target Node (triggered)
```

`PuzzleGraph.targetsFor()`, `incomingEdgesFor()`, `outgoingEdgesFor()` support traversal and debug rendering.

---

## Event Communication Model

| Event | Typical use |
|-------|-------------|
| `activated` | Player pressed interact on capable node |
| `deactivated` | Actor left zone |
| `triggered` | Graph-forwarded or zone enter |
| `stateChanged` | Node state updated by rule |
| `puzzleCompleted` | Puzzle solved |
| `reset` | Puzzle reset |

Objects never reference each other directly — only through published events and graph rules.

---

## Interaction Contract

| Kind | Declared via | Routed by |
|------|--------------|-----------|
| `activate` | `interaction_activate=true` | E/F when in range |
| `enter` | `interaction_zone` or `interaction_enter` | Player overlap |
| `exit` | `interaction_zone` or `interaction_exit` | Player leaves zone |

The player and `InteractionSystem` only know `InteractionRequest` — never concrete object types.

---

## Tiled Authoring — `interactive` Object Group

### Properties

| Property | Purpose |
|----------|---------|
| `puzzle_id` | Groups nodes into one puzzle |
| `object_id` | Optional override of Tiled object id |
| `trigger_id` | Trigger identifier for graph/debug |
| `target_id` / `targets` | Comma-separated target node IDs |
| `initial_state` | locked, active, disabled, solved, failed |
| `interaction_activate` | Enable E/F interact |
| `interaction_zone` | Enable enter/exit zone detection |
| `interaction_radius` | Optional override |

### Object `type`

Opaque string stored as `objectType` (e.g. `puzzle_node`, `puzzle_zone`). Step 7 will map types to concrete components.

### Prototype level

`prototype_level.tmx` includes generic `puzzle_node` and `puzzle_zone` markers for pipeline validation — not playable puzzle content.

---

## Debug

`PuzzleDebugConfig.prototype()` (dev builds):

| Toggle | Shows |
|--------|-------|
| `showInteractionZones` | Capability radii |
| `showTriggerLinks` | Graph edges |
| `showPuzzleState` | Node ID, type, state |
| `showEventFlow` | Recent event arrows |

---

## Tests

| Package | Coverage |
|---------|----------|
| echo_core | Graph traversal, factory rules, controller lifecycle, runtime register/dispose, event bus, TMX puzzle node parsing |
| echo_app | Prototype level loads `puzzleNodes`; lifecycle with puzzle runtime |

```bash
melos run analyze
melos run test
```

---

## Step 7 Recommendations

1. Implement **concrete interactive objects** (lever, door, pressure plate) as plugins implementing the interaction contract
2. Map Tiled `objectType` strings to Flame components via a registry
3. Add **explicit custom rules** in Tiled or JSON sidecar for non-default puzzle logic
4. Build the **first playable puzzle room** using framework + new components
5. Wire **`puzzleCompleted`** to level/room unlock
6. Add echo device as a specialized node type on top of the graph
