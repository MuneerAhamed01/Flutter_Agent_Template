# ADR 0004: World Layers and Entity Architecture

**Status:** Accepted  
**Date:** 2026-07-12  
**Phase:** 2 — Foundation (Step 3)

## Context

Phase 2 Step 2 established bootstrap, assets, camera, and an empty `EchoWorld`. Step 3 must introduce a scalable runtime hierarchy for entities, environment objects, and future puzzle systems — without implementing gameplay (movement, input, physics, collision).

Requirements:

- Structured world container with explicit render layers
- Base entity architecture supporting player, NPCs, platforms, creatures, interactables
- Placeholder player to validate rendering and camera follow
- Clean initialization separated from constructors
- Composition over deep inheritance

## Decision

1. **Layered world hierarchy** — `EchoWorld` owns seven `WorldLayer` containers (`background`, `environment`, `interactive`, `entities`, `effects`, `foreground`, `debug`). Each layer is a Flame `Component` with a fixed `priority` derived from `WorldLayerKind`. All runtime objects are added via `EchoWorld.addToLayer()` — never directly to the world root.

2. **Thin entity base** — `EchoEntity extends PositionComponent` carries `id` and `EntityRole`. Behaviour and rendering are added via child components, not subclass chains.

3. **Composable visuals** — `EntityVisual` abstract base with `RectangleEntityVisual` (placeholder) and `SpriteEntityVisual` (asset pipeline). Swapping visuals does not require entity class changes.

4. **Camera target mixin** — `CameraTarget` mixin on `PositionComponent` marks followable entities without coupling entities to the camera system.

5. **Bootstrap-owned initialization** — `EchoWorld.buildRuntime()` is called from `InitializeWorldTask` via `EchoWorldInitializer`. Constructors and `onLoad` do not build the hierarchy.

6. **Camera follow hook** — `EchoCameraController.followTarget()` wraps `camera.follow()` with explicit defaults. Dead zones and smoothing are deferred to Step 4+.

7. **Asset path convention** — `AssetPaths.playerPlaceholder` and `AssetPaths.image()` in `echo_core` for future sprite loading. Step 3 uses geometric placeholder rendering; no asset file required yet.

## Rationale

### Why layer containers instead of z-index on every component?

Centralized layers enforce draw order by convention. Systems know where to spawn objects (`WorldLayerKind.entities` for the player, `interactive` for puzzle triggers) without coordinating priorities across teams of components.

### Why mixin for camera target instead of interface on EchoEntity?

Cinematic focus points, debug markers, or temporary targets may need camera follow without being full entities. A mixin keeps the camera system decoupled.

### Why RectangleEntityVisual instead of loading a sprite now?

No placeholder sprite file exists yet. A geometric visual validates the render pipeline and can be replaced by `SpriteEntityVisual` when `AssetPaths.playerPlaceholder` is registered in `ImageAssetLoader`.

### Why EchoWorldInitializer separate from EchoWorld?

Bootstrap owns startup order (assets → camera → world). `EchoWorldInitializer` connects world composition with camera follow without bloating `InitializeWorldTask` or putting camera logic inside `EchoWorld`.

## Consequences

**Positive**

- Future features add to the correct layer without restructuring the hierarchy
- Entity visuals, movement, collision can be added as sibling/child components in Step 4+
- Camera follow is wired and testable before input exists
- `melos run test` validates layers, player spawn, and camera follow

**Negative**

- Seven empty layers exist at startup (minimal overhead)
- `EchoWorld.buildRuntime()` must complete before gameplay systems assume layers exist

## Alternatives Considered

1. **Single World with per-component priority** — rejected; priority coordination becomes fragile as object count grows
2. **Deep entity inheritance (PlayerEntity → AnimatedEntity → EchoEntity)** — rejected; composition is more flexible for Flame components
3. **Initialize layers in EchoWorld.onLoad** — rejected; bootstrap must control order after assets and camera are ready
4. **Domain EntityRole in echo_core** — deferred; no domain rules yet; taxonomy stays in `echo_app` until puzzle/NPC models exist

## Related

- [0003-game-bootstrap-viewport.md](0003-game-bootstrap-viewport.md)
- [../features/foundation/PHASE_2_STEP_3.md](../features/foundation/PHASE_2_STEP_3.md)
- [../architecture/OVERVIEW.md](../architecture/OVERVIEW.md)
