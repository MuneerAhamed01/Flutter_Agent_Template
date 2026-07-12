# Phase 2, Step 2 — Game Bootstrap

> **ECHO** — 2D atmospheric sci-fi puzzle-platformer  
> **Stack:** Flutter · Flame · Riverpod · FVM · Melos

## Overview

This step prepares the game engine for future gameplay systems. The app still launches to a black canvas with no player, physics, or puzzles. Infrastructure only.

## What Was Added

### Bootstrap pipeline

`GameBootstrap` coordinates startup tasks in order:

1. `InitializeAssetsTask` — loads registered asset categories
2. `ConfigureCameraTask` — applies explicit viewfinder defaults
3. `InitializeWorldTask` — extension point for future world setup

`EchoGame.onLoad()` runs bootstrap after Flame's own load completes.

### Asset loading

`EchoAssetLoader` with category loaders:

| Category | Class | Status |
|----------|-------|--------|
| Images | `ImageAssetLoader` | Infrastructure ready; no sprites loaded yet |
| Audio | `AudioAssetLoader` | Stub — validates `AssetPaths.audio` |
| Levels | `LevelAssetLoader` | Stub — validates `AssetPaths.levels` |

All paths use `AssetPaths` from `echo_core`.

### Camera and viewport

- Virtual resolution: **1280×720** (`EchoViewportConfig`)
- `CameraComponent.withFixedResolution` with letterboxing
- Viewfinder: `Anchor.center`, zoom `1.0`

### World

`EchoWorld` — empty typed `World` subclass. Future entities attach here.

## Project Layout (game module)

```
packages/echo_app/lib/game/
├── echo_game.dart
├── game_providers.dart
├── bootstrap/
│   ├── bootstrap_context.dart
│   ├── bootstrap_result.dart
│   ├── bootstrap_task.dart
│   ├── game_bootstrap.dart
│   └── tasks/
├── assets/
│   ├── asset_load_category.dart
│   ├── echo_asset_loader.dart
│   └── loaders/
├── camera/
│   └── echo_camera_config.dart
├── viewport/
│   └── echo_viewport_config.dart
└── world/
    └── echo_world.dart
```

## Initialization Flow

```
main() → ProviderScope → EchoApplication → GameWidget
  → EchoGame constructor (EchoWorld + CameraComponent)
  → EchoGame.onLoad()
    → GameBootstrap.run()
      → InitializeAssetsTask
      → ConfigureCameraTask
      → InitializeWorldTask
    → BootstrapResult (success or failure logged)
```

## Commands

```bash
melos bootstrap
melos run analyze
melos run test
cd packages/echo_app && fvm flutter run
```

## Verification Checklist

- [ ] Black screen on launch (no errors in console)
- [ ] `melos run analyze` — zero issues
- [ ] `melos run test` — all green
- [ ] Bootstrap completes (`isBootstrapComplete` true after load)

## Next Steps (Phase 2 Step 3)

1. **Player placeholder** — static sprite in `EchoWorld`
2. **Camera follow** — `camera.follow(player)` with dead zones
3. **World layers** — level, entities, effects containers
4. **Placeholder image asset** — validate image loader end-to-end

## Related

- [PHASE_2_STEP_1.md](PHASE_2_STEP_1.md)
- [../../decisions/0003-game-bootstrap-viewport.md](../../decisions/0003-game-bootstrap-viewport.md)
- [../../state/CURRENT_STATE.md](../../state/CURRENT_STATE.md)
