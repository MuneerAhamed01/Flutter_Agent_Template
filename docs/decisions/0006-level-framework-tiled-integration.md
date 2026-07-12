# ADR 0006: Level Framework and Tiled Integration

**Status:** Accepted  
**Date:** 2026-07-12  
**Phase:** 2 — Foundation (Step 5)

## Context

Phase 2 Step 4 delivered a player controller, collision response, and hand-placed test geometry in `EchoWorld`. Step 5 must replace hardcoded level content with a reusable pipeline that loads Tiled `.tmx` files, builds runtime worlds, and supports load/unload/reload — without puzzle mechanics or story scripting.

Requirements:

- Tiled integration fitting the existing Flame + bootstrap architecture
- Clear separation between level data, loading, building, and runtime lifecycle
- Domain models in `echo_core`; rendering and construction in `echo_app`
- Player spawn and camera bounds from level data
- Automatic collision geometry from Tiled object layers
- One prototype level to validate the pipeline

## Decision

1. **Dual-package level pipeline** — `TmxLevelParser` and `LevelDefinition` in `echo_core` (pure Dart, `tiled` package). `LevelLoader`, `LevelBuilder`, `LevelTiledRenderer`, and `LevelManager` in `echo_app`.

2. **Tiled via `flame_tiled` + `tiled`** — `tiled` parses `.tmx` XML into domain models. `flame_tiled` renders tile layers via `RenderableTiledMap.fromString`. Tilesets preload through `InitializeAssetsTask`.

3. **Tiled authoring conventions** — Documented in `LevelLayerNames`:
   - Tile layers: `background`, `environment`, `foreground`
   - Object groups: `collision` (AABB shapes), `spawns` (player, checkpoint, object markers)
   - Map properties: `level_id`, `camera_width`, `camera_height` (optional `camera_x`, `camera_y`)

4. **Loader vs builder split** — `LevelLoader` reads assets and validates. `LevelBuilder` populates existing `EchoWorld` layers. `EchoWorld` no longer owns level content — only layer containers.

5. **Lifecycle via `LevelSession`** — Phases: `unloaded → loaded → built → active → exiting → disposed`. `LevelManager` coordinates session, camera wiring, and debug overlays.

6. **Collision from object group** — `collision` object group rectangles become `LevelCollisionShape` in core, then `EnvironmentPlatform` + `SolidEntityHitbox` in the builder. Collision `type` maps to `LevelCollisionKind` for future one-way, hazard, and moving platforms.

7. **Spawn points** — `spawns` object group with `type`/`name` tokens (`player`, `checkpoint`, `object`). Player position derived from spawn marker feet position.

8. **Camera bounds from level** — `EchoCameraFollowConfig.fromLevelBounds()` replaces viewport-fixed bounds. Prototype level: 1920×736 scrollable area.

9. **Debug isolation** — `LevelDebugOverlay` on the `debug` layer, controlled by `LevelDebugConfig`. Separate from `PlayerDebugOverlay`.

10. **Layer routing** — `LevelLayerMapper` maps Tiled tile layer names to `WorldLayerKind` without per-level code.

## Rationale

### Why parse TMX in echo_core?

Level data is domain truth — spawn positions, collision shapes, and bounds are independent of Flame. Unit tests validate parsing without Flutter bindings.

### Why not couple loading to EchoWorld?

Future level transitions, chapter loading, and reload require lifecycle management outside the world container. `EchoWorld` stays a stable layer hierarchy; content is ephemeral.

### Why object-group collision instead of tile collision?

Rectangle objects in Tiled are authorable, support future metadata (one-way, hazard), and map directly to the existing `SolidEntityHitbox` system. Tile-based collision can be added later without changing the loader API.

### Why LevelManager on EchoGame?

Bootstrap and future transition systems need a single entry point for load/build/enter/unload. `EchoWorldInitializer` delegates to `levelManager.loadBuildAndEnter`.

## Consequences

**Positive**

- New levels are `.tmx` files + assets — no engine code changes
- Clean load/unload/reload for future chapter transitions
- Camera scrolls within level-defined bounds
- Collision and spawns are data-driven

**Negative**

- Authors must follow `LevelLayerNames` conventions
- Single `TiledComponent` renders all tile layers until per-layer splitting is needed
- `LevelCollisionKind` values beyond `solid` are parsed but not simulated yet

## Alternatives Considered

1. **Parse TMX only in echo_app** — rejected; reduces testability and violates package boundary
2. **Embed level loading in EchoWorld.buildRuntime** — rejected; prevents clean lifecycle and transitions
3. **Tile-based collision only** — rejected; harder to annotate one-way/hazard/moving types
4. **Custom JSON level format** — rejected; Tiled is industry standard and designer-friendly

## Related

- [0004-world-layers-entity-architecture.md](0004-world-layers-entity-architecture.md)
- [0005-player-controller-platformer-movement.md](0005-player-controller-platformer-movement.md)
- [../features/foundation/PHASE_2_STEP_5.md](../features/foundation/PHASE_2_STEP_5.md)
