# Phase 2, Step 5 — Level Framework & Tiled Integration

> **Status:** Complete  
> **Reference:** [ADR 0006](../../decisions/0006-level-framework-tiled-integration.md)

## Objective

Create the level pipeline that transforms a Tiled level into a playable game world — infrastructure only, not content. The engine loads, builds, unloads, and reloads levels cleanly.

---

## Architecture Overview

```
Bootstrap
  InitializeAssetsTask  → preload tileset + player sprite
  InitializeWorldTask   → EchoWorldInitializer
                              ↓
                         LevelManager.loadBuildAndEnter()
                              ↓
                    ┌─────────┴─────────┐
                    ↓                   ↓
              LevelLoader           LevelSession
           (read + validate)     (lifecycle phases)
                    ↓
            LevelDefinition (echo_core)
                    ↓
              LevelBuilder
         ┌────────┼────────┐
         ↓        ↓        ↓
  TiledComponent  Collision  Player
  (tile render)   platforms  spawn
         ↓
    EchoWorld layers (background … debug)
```

---

## echo_core (Pure Dart)

| File | Responsibility |
|------|----------------|
| `level/level_definition.dart` | Parsed level data |
| `level/level_bounds.dart` | Map and camera bounds |
| `level/level_spawn_point.dart` | Spawn markers with `feetPosition` |
| `level/level_collision_shape.dart` | Collision rectangles |
| `level/level_collision_kind.dart` | solid, oneWay, hazard, moving |
| `level/spawn_point_kind.dart` | player, checkpoint, object |
| `level/level_layer_names.dart` | Tiled naming conventions |
| `level/level_id.dart` | Typed level identifier |
| `level/level_load_exception.dart` | Loading/validation errors |
| `level/tmx_level_parser.dart` | TMX → `LevelDefinition` |

---

## echo_app (Flame Integration)

| File | Responsibility |
|------|----------------|
| `level/level_loader.dart` | Asset read + validation |
| `level/level_builder.dart` | World population from load result |
| `level/level_tiled_renderer.dart` | `flame_tiled` component creation |
| `level/level_layer_mapper.dart` | Tiled layer → `WorldLayerKind` |
| `level/level_session.dart` | Load/build/enter/exit/dispose/reload |
| `level/level_manager.dart` | Active session + camera/debug wiring |
| `level/level_runtime.dart` | Tracks spawned components |
| `level/level_lifecycle_phase.dart` | Lifecycle enum |
| `level/level_debug_overlay.dart` | Level debug visualization |
| `level/level_debug_config.dart` | Debug toggles |

---

## Tiled Authoring Conventions

### Map properties

| Property | Purpose |
|----------|---------|
| `level_id` | Stable level identifier |
| `camera_width` | Scrollable camera width |
| `camera_height` | Scrollable camera height |
| `camera_x`, `camera_y` | Optional camera origin (default 0,0) |

### Tile layers

| Name | World layer |
|------|-------------|
| `background` | `WorldLayerKind.background` |
| `environment` | `WorldLayerKind.environment` |
| `foreground` | `WorldLayerKind.foreground` |

### Object groups

| Name | Content |
|------|---------|
| `collision` | Rectangle objects → collision shapes |
| `spawns` | Spawn markers (player, checkpoint, object) |

### Collision object types

| Tiled `type` | `LevelCollisionKind` |
|--------------|----------------------|
| `solid` (default) | `solid` |
| `one_way` / `oneway` | `oneWay` |
| `hazard` | `hazard` |
| `moving` | `moving` |

Only `solid` is simulated in Step 5.

### Spawn markers

Recognized by `type`, `name`, or `spawn` property containing: `player`, `checkpoint`, or default `object`.

---

## Level Loading Pipeline

```
1. LevelLoader.load(assetPath)
     → read TMX string from Flutter assets
     → TmxLevelParser.parse()
     → LevelDefinitionValidator.validate()
     → LevelLoadResult

2. LevelBuilder.build(loadResult, world, context)
     → LevelTiledRenderer.createComponent() → tile layer
     → collision shapes → EnvironmentPlatform per solid
     → player spawn → PlaceholderPlayer at feet position
     → LevelRuntime (tracks spawned components)

3. LevelSession.enter()
     → mark runtime active

4. LevelManager wires camera + debug overlays
     → EchoCameraFollowConfig.fromLevelBounds()
     → DeadZoneFollowBehavior on player
```

---

## Collision Generation

1. TMX `collision` object group → `LevelCollisionShape` list in `LevelDefinition`
2. `LevelBuilder` iterates shapes where `kind == solid`
3. Each shape becomes `EnvironmentPlatform` with `SolidEntityHitbox`
4. Player `PlayerCollisionResolver` uses existing axis-separated AABB response

No hand-placed platforms in code — prototype level defines all geometry in `prototype_level.tmx`.

---

## Spawn System

| Kind | Purpose | Step 5 status |
|------|---------|---------------|
| `player` | Player spawn position | Required — validated at load |
| `checkpoint` | Future respawn points | Parsed, not used |
| `object` | Future generic spawns | Parsed, not used |

Player position: horizontal center + bottom of spawn rectangle (`feetPosition`), anchor-adjusted for `PlaceholderPlayer` center anchor.

---

## Camera Bounds

- Parsed from map properties (`camera_width`, `camera_height`)
- Defaults to full map size if not specified
- `EchoCameraFollowConfig.fromLevelBounds()` creates Flame `Rectangle` world bounds
- Prototype: 1920×736 (wider than 1280 viewport — horizontal scroll)

---

## Level Lifecycle

```
unloaded → loaded → built → active → exiting → disposed
                ↑___________________________|
                         reload()
```

| Phase | Action |
|-------|--------|
| `load` | Read + validate TMX |
| `build` | Populate world layers |
| `enter` | Mark active |
| `exit` | Mark inactive |
| `dispose` | Remove spawned components, clear player ref |
| `reload` | dispose → load → build → enter |

---

## Prototype Level

**File:** `assets/levels/prototype_level.tmx`  
**Tileset:** `assets/images/levels/prototype_tileset.png`

Contents:
- 60×23 tile map (1920×736 px)
- Ground + two elevated platforms (collision objects)
- Player spawn at (600, 608)
- Environment tile layer with ground tiles

---

## Debug

`LevelDebugConfig.prototype()` enables on the debug layer:

| Toggle | Shows |
|--------|-------|
| `showSpawnPoints` | Spawn rectangles + kind labels |
| `showCollisionShapes` | Collision object outlines |
| `showCameraBounds` | Level camera rectangle |
| `showTileGrid` | Optional tile grid |

Disabled in tests via `LevelDebugConfig.disabled`.

---

## Verification

```bash
melos bootstrap
melos run analyze
melos run test
cd packages/echo_app && fvm flutter run
```

**Expected:** Player spawns on Tiled ground; platforms from collision objects; camera scrolls horizontally within 1920px bounds.

---

## Step 6 Recommendations

1. Implement `LevelCollisionKind.oneWay` and `hazard` response
2. Add puzzle object spawn factory for `interactive` layer
3. Split per-layer `TiledComponent` when background/foreground art is added
4. Chapter/room transition API on `LevelManager`
5. Checkpoint respawn using parsed `checkpoint` spawn points
