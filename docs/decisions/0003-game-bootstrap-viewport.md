# ADR 0003: Game Bootstrap and Fixed-Resolution Viewport

**Status:** Accepted  
**Date:** 2026-07-12  
**Phase:** 2 — Foundation (Step 2)

## Context

Phase 2 Step 1 established a minimal `EchoGame` with a black canvas. Step 2 must prepare the engine for future gameplay systems (player, levels, puzzles, audio) without implementing them. We need:

- A structured startup sequence that can grow without becoming a God class
- Reusable asset loading infrastructure using `AssetPaths` from `echo_core`
- Explicit camera and viewport configuration for consistent gameplay across devices
- An empty world hierarchy as the root for future entities

## Decision

1. **Composable bootstrap pipeline** — `GameBootstrap` runs an ordered list of `BootstrapTask` implementations via a shared `BootstrapContext`. `EchoGame.onLoad()` delegates to bootstrap after Flame's own load completes.

2. **Asset category registry** — `EchoAssetLoader` registers `AssetLoadCategory` loaders (images, audio stub, levels stub). All paths derive from `AssetPaths`; no hardcoded asset paths in game code.

3. **Fixed 1280×720 viewport** — `CameraComponent.withFixedResolution` via `EchoCameraConfig.create()`. Flame letterboxes/pillarboxes on non-16:9 screens.

4. **Explicit camera defaults** — `ConfigureCameraTask` applies viewfinder anchor (`Anchor.center`) and zoom (`1.0`) explicitly rather than relying on implicit Flame defaults.

5. **Typed empty world** — `EchoWorld extends World` as `FlameGame<EchoWorld>`. No gameplay components yet.

6. **Constructor wiring** — `EchoWorld` and configured `CameraComponent` are passed to `FlameGame` in the constructor; bootstrap handles initialization, not structural setup.

## Rationale

### Why a task pipeline instead of a monolithic bootstrap class?

Future systems (audio, save data, level loading, settings) can register new `BootstrapTask` or `AssetLoadCategory` implementations without modifying `EchoGame`. Each task is independently testable.

### Why 1280×720 fixed resolution?

- Consistent puzzle layouts and camera math across phones, tablets, and desktop
- 16:9 aspect ratio with automatic letterboxing via `FixedResolutionViewport`
- Lower GPU cost than 1080p on mid-tier mobile while remaining commercial quality
- Aligns with foundation roadmap guidance (fixed resolution, letterboxing)

### Why asset categories instead of a single loader?

Images, audio, and levels have different loading mechanisms (Flame `Images`, Flame Audio, Tiled parsing). A registry keeps each concern isolated and extensible. Stubs for audio and levels establish the contract before those systems exist.

### Why not put bootstrap in echo_core?

Bootstrap depends on Flame (`Images`, `CameraComponent`, `World`). Per ADR 0002, Flame code stays in `echo_app/lib/game/`.

## Consequences

**Positive**

- Clean startup order: assets → camera → world
- Bootstrap failures are captured in `BootstrapResult` without crashing the app shell
- Viewport and camera are ready for follow, bounds, zoom, and cinematic movement in Step 3
- Injectable `GameBootstrap` enables unit testing without a widget tree

**Negative**

- Fixed resolution letterboxes on ultrawide or very tall screens (intentional tradeoff)
- `InitializeWorldTask` is currently a no-op extension point until world layers are added in Step 3

## Alternatives Considered

1. **MaxViewport** — rejected; stretches content across aspect ratios, breaking puzzle layout consistency
2. **1920×1080** — rejected for now; higher fidelity at cost of mobile performance; easily changed in `EchoViewportConfig`
3. **Monolithic `EchoGame.onLoad()`** — rejected; would grow into a God class as systems are added
4. **Riverpod-driven bootstrap state** — deferred; no loading UI in Step 2 scope

## Related

- [0002-game-foundation-flame-riverpod.md](0002-game-foundation-flame-riverpod.md)
- [../features/foundation/PHASE_2_STEP_2.md](../features/foundation/PHASE_2_STEP_2.md)
- [../architecture/OVERVIEW.md](../architecture/OVERVIEW.md)
