# Phase 2, Step 3 — World & Entity Architecture

> **ECHO** — 2D atmospheric sci-fi puzzle-platformer  
> **Stack:** Flutter · Flame · Riverpod · FVM · Melos

## Overview

This step transforms the empty `EchoWorld` into a structured runtime hierarchy with layers, a base entity architecture, a placeholder player, and camera follow — without gameplay (movement, input, physics, collision).

## What Was Added

### World layers

Seven named layers inside `EchoWorld`, each a Flame `Component` with explicit render priority:

| Layer | Kind | Purpose |
|-------|------|---------|
| Background | `background` | Parallax, sky |
| Environment | `environment` | Static scenery, terrain |
| Interactive | `interactive` | Puzzle triggers, doors, switches |
| Entities | `entities` | Player, NPCs, platforms, creatures |
| Effects | `effects` | Particles, VFX |
| Foreground | `foreground` | Occluders in front of player |
| Debug | `debug` | Hitboxes, labels (optional) |

Add objects via `world.addToLayer(kind, component)` — not directly to the world root.

### Entity foundation

| Type | Path | Role |
|------|------|------|
| `EchoEntity` | `entities/echo_entity.dart` | Thin `PositionComponent` base (`id`, `EntityRole`) |
| `EntityRole` | `entities/entity_role.dart` | Runtime classification enum |
| `CameraTarget` | `entities/camera_target.dart` | Mixin for camera-followable components |
| `EntityVisual` | `entities/components/entity_visual.dart` | Abstract visual component |
| `RectangleEntityVisual` | `entities/components/rectangle_entity_visual.dart` | Geometric placeholder |
| `SpriteEntityVisual` | `entities/components/sprite_entity_visual.dart` | Sprite-based visual (asset pipeline) |
| `PlaceholderPlayer` | `entities/player/placeholder_player.dart` | Static player at viewport center |

### Camera integration

`EchoCameraController.followTarget()` connects the camera to the placeholder player via Flame's `FollowBehavior`. No dead zones or smoothing yet.

### World initialization

```
InitializeWorldTask
  → EchoWorldInitializer.initialize()
    → EchoWorld.buildRuntime()  (layers + player)
    → EchoCameraController.followTarget(player)
```

### Asset paths

`AssetPaths.playerPlaceholder` and `AssetPaths.image()` added to `echo_core` for future sprite loading. Step 3 uses `RectangleEntityVisual` — no image file required.

## Project Layout (game module)

```
packages/echo_app/lib/game/
├── world/
│   ├── echo_world.dart
│   ├── echo_world_initializer.dart
│   ├── world_layer.dart
│   └── world_layer_kind.dart
├── entities/
│   ├── echo_entity.dart
│   ├── entity_role.dart
│   ├── camera_target.dart
│   ├── components/
│   │   ├── entity_visual.dart
│   │   ├── rectangle_entity_visual.dart
│   │   └── sprite_entity_visual.dart
│   └── player/
│       └── placeholder_player.dart
└── camera/
    ├── echo_camera_config.dart
    └── echo_camera_controller.dart
```

## Commands

```bash
melos bootstrap
melos run analyze
melos run test
cd packages/echo_app && fvm flutter run
```

## Verification Checklist

- [ ] Cyan rectangle visible at screen center on launch
- [ ] `melos run analyze` — zero issues
- [ ] `melos run test` — all green
- [ ] Bootstrap completes with layers and player spawned

## Next Steps (Phase 2 Step 4)

1. **Input foundation** — keyboard/touch input routing
2. **Player controller** — movement without physics engine yet
3. **Camera dead zones** — follow smoothing and bounds
4. **Sprite swap** — load `AssetPaths.playerPlaceholder` via `ImageAssetLoader`

## Related

- [PHASE_2_STEP_2.md](PHASE_2_STEP_2.md)
- [PHASE_2_STEP_3_COMPLETE.md](PHASE_2_STEP_3_COMPLETE.md) — **full Step 3 reference (read before Step 4)**
- [../../decisions/0004-world-layers-entity-architecture.md](../../decisions/0004-world-layers-entity-architecture.md)
- [../../state/CURRENT_STATE.md](../../state/CURRENT_STATE.md)
