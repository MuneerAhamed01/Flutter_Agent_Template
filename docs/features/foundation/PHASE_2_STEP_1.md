# Phase 2, Step 1 — Project Foundation

> **ECHO** — 2D atmospheric sci-fi puzzle-platformer  
> **Stack:** Flutter · Flame · Riverpod · FVM · Melos

## Overview

This step creates a commercial-grade **foundation** only. The app launches to an empty black Flame canvas. No gameplay systems are implemented.

## Project Layout

```
ECHO_CORE/
├── .fvm/                          # FVM-pinned Flutter stable
├── melos.yaml                     # Monorepo scripts
├── packages/
│   ├── echo_core/                 # Pure Dart — domain & shared constants
│   │   └── lib/src/assets/        # AssetPaths (no Flutter)
│   └── echo_app/                  # Flutter + Flame shell
│       ├── assets/
│       │   ├── images/            # Sprites, tilesets (future)
│       │   ├── audio/             # SFX & music (future)
│       │   └── levels/            # Tiled exports (future)
│       └── lib/
│           ├── main.dart          # ProviderScope entry
│           ├── app/               # Flutter shell (MaterialApp, GameWidget)
│           └── game/              # Flame game loop (EchoGame)
└── docs/
    ├── architecture/TECHNOLOGY_STACK.md
    ├── decisions/0002-game-foundation-flame-riverpod.md
    └── features/foundation/
```

## Architecture

```mermaid
flowchart TB
  subgraph flutter ["echo_app — Flutter shell"]
    Main[main.dart]
    App[EchoApplication]
    GW[GameWidget]
    RP[Riverpod Providers]
  end
  subgraph flame ["echo_app — Flame"]
    EG[EchoGame]
  end
  subgraph core ["echo_core — Pure Dart"]
  AP[AssetPaths]
  Domain[Future domain models]
  end
  Main --> App
  App --> RP
  App --> GW
  GW --> EG
  EG -.->|loads via paths| AP
  Domain --> EG
```

### Layer responsibilities

| Layer | Package | Responsibility |
|-------|---------|----------------|
| Domain | `echo_core` | Puzzle rules, level models, constants — **no Flutter** |
| Game loop | `echo_app/lib/game/` | Flame components, world, camera, entities |
| Shell | `echo_app/lib/app/` | `MaterialApp`, overlays, menus (future) |
| Assets | `echo_app/assets/` | Binary content; paths defined in `echo_core` |

### Why not a separate `echo_engine` package?

For a single-game monorepo at this stage, `lib/game/` inside `echo_app` keeps the dependency graph simple. Extract an engine package when sharing code across multiple targets or when engine versioning needs isolation.

## Key Classes

### `EchoGame`

Minimal `FlameGame` subclass. Black background (`#000000`). All future components are added via `onLoad` or world APIs in later phases.

### `EchoApplication`

`ConsumerWidget` wrapping `GameWidget` in a black `Scaffold`. `debugShowCheckedModeBanner` is disabled for a clean game presentation.

### `AssetPaths`

Pure Dart constants for asset directory roots. When adding a new category:

1. Add constant to `echo_core/lib/src/assets/asset_paths.dart`
2. Create folder under `echo_app/assets/`
3. Register folder in `echo_app/pubspec.yaml`
4. Add unit test assertion if needed

## Dependencies

| Package | Where | Purpose |
|---------|-------|---------|
| `flame` | echo_app | Game engine |
| `flutter_riverpod` | echo_app | DI and app state |
| `flutter_lints` | echo_app | Analysis |
| `lints` | echo_core | Analysis |

## Commands

```bash
# One-time / after clone
melos bootstrap

# Quality gate
melos run analyze
melos run test

# Run on device or simulator
cd packages/echo_app
fvm flutter run
```

## Verification Checklist

- [ ] Black screen on launch (no errors in console)
- [ ] `melos run analyze` — zero issues
- [ ] `melos run test` — all green
- [ ] Asset folders exist with `.gitkeep`

## Next Steps (Phase 2+)

1. **Step 2 — Game loop hooks:** `onLoad`, asset preloading via `AssetPaths`
2. **Camera & viewport:** fixed resolution, letterboxing
3. **World scaffold:** `World` + component hierarchy
4. **Player placeholder:** static sprite, no movement yet
5. **Overlay UI:** Riverpod-driven HUD shell
6. **ADR per major system** before implementing puzzles or persistence

## Related

- [RFC.md](RFC.md)
- [../../architecture/TECHNOLOGY_STACK.md](../../architecture/TECHNOLOGY_STACK.md)
- [../../decisions/0002-game-foundation-flame-riverpod.md](../../decisions/0002-game-foundation-flame-riverpod.md)
- [../../state/CURRENT_STATE.md](../../state/CURRENT_STATE.md)
