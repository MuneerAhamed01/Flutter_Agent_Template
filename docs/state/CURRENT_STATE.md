# Current State

> **Update this file after every meaningful change.**

Last updated: Phase 2 Step 6 — puzzle framework and interaction architecture

## Phase

**Phase 2, Step 6** complete. Reusable event-driven puzzle framework with graph, lifecycle, generic interaction contract, Tiled metadata parsing, debug visualization, and level runtime integration. No concrete puzzle objects yet.

## What Exists

### Monorepo
- [x] Melos workspace with `echo_core` and `echo_app`
- [x] FVM pinned to Flutter stable
- [x] Agent rules in `.cursor/rules/`
- [x] Platform bundle ID `com.echo.echoapp` (Android/iOS)

### echo_core
- [x] Pure Dart package (no Flutter imports)
- [x] `LevelDefinition` / `TmxLevelParser` — TMX → domain models (collision, spawns, puzzle nodes)
- [x] `LevelLayerNames` — Tiled conventions including `interactive` object group
- [x] Player movement system (Step 4)
- [x] **Puzzle framework** — `PuzzleController`, `PuzzleGraph`, `PuzzleEventBus`, `PuzzleRuntime`
- [x] **Puzzle domain** — nodes, conditions, actions, rules, generic event types
- [x] **Interaction contract** — `InteractionRequest`, `InteractionCapabilities`
- [x] `PuzzleDefinitionFactory` — graph wiring from Tiled targets
- [x] Unit tests for puzzle graph, runtime, TMX parsing, player movement

### echo_app — Step 6 (Puzzle Framework)
- [x] `PuzzleBuilder` — registers `PuzzleRuntime` from level data
- [x] `InteractionSystem` — capability-driven routing (activate, enter, exit)
- [x] `PuzzleNodeDebugMarker` — debug-only node visualization
- [x] `PuzzleDebugOverlay` — graph links, zones, state, event flow
- [x] `LevelRuntime.resetPuzzles()` — reset without rebuild
- [x] Prototype level includes generic puzzle node metadata (framework validation)

### echo_app — Step 5 (Level Framework)
- [x] Full Tiled level pipeline (loader, builder, session, lifecycle)
- [x] `prototype_level.tmx` — playable movement prototype

### echo_app — Step 4 (Player Controller)
- [x] Platformer movement, collision, state machine, debug overlay

### echo_app — Step 3 (World & Entity Architecture)
- [x] `EchoWorld` layered container including `interactive` layer

### Documentation
- [x] ADR 0002–0007
- [x] `PHASE_2_STEP_6.md`

## What Does NOT Exist Yet

- [ ] Concrete interactive objects (lever, door, pressure plate, echo device)
- [ ] First playable puzzle room
- [ ] Custom puzzle rule authoring beyond graph propagation
- [ ] Echo mechanic gameplay
- [ ] One-way platforms / hazard collision response
- [ ] Sprite-sheet player animations
- [ ] Audio, UI overlays, save system, chapter transitions

## How to Run

```bash
melos bootstrap
melos run analyze
melos run test
cd packages/echo_app && fvm flutter run
```

**Controls:** Arrow keys / WASD, Space jump, Shift run, **E/F interact** (on nodes with `interaction_activate`). Debug overlays show puzzle graph in dev.

## Next Up

1. Phase 2 Step 7 — Interactive puzzle objects and first playable puzzle
2. Tiled `objectType` → component registry
3. Echo device implementation on puzzle graph
4. One-way and hazard collision kinds
