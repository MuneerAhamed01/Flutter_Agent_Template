# Project Context

> Single-page context for AI agents and contributors.

## Project

**Name:** ECHO CORE GAME

**Description:** A commercial-quality 2D atmospheric sci-fi puzzle-platformer built with Flutter and Flame. Inspired by Limbo, INSIDE, Little Nightmares, and Planet of Lana — focused on environmental storytelling, exploration, and puzzles rather than combat.

## Long-Term Vision

The finished game will include a seamless handcrafted world, the signature Echo puzzle mechanic, dynamic lighting, interactive environmental objects, physics-based puzzles, checkpoints and save/load, adaptive audio, multiple chapters, and mobile-first controls with future desktop support — targeting 60 FPS on mid-range devices.

**Current phase:** building the technical foundation, not gameplay features.

## Architecture Philosophy

Strict separation of responsibilities:

```
packages/echo_core/   Pure Dart — domain models, puzzle logic, rules, constants
packages/echo_app/    Flutter + Flame — rendering, game loop, assets, input, audio, UI
```

Principles: SOLID, clean architecture where appropriate, composition over inheritance, feature-oriented design, low coupling, high cohesion, testability, readability, scalability.

## Key Packages

| Package | Role |
|---------|------|
| `echo_core` | Domain models, puzzle rules, shared constants (`AssetPaths`) |
| `echo_app` | Flame game (`EchoGame`), bootstrap, camera, viewport, world, Flutter shell |

## Tech Stack

| Layer | Technology |
|-------|------------|
| Core | Pure Dart |
| Game engine | Flame ^1.37.0 |
| App state | Riverpod ^3.3.2 |
| UI shell | Flutter (stable via FVM) |
| Monorepo | Melos |
| Analysis | flutter_lints / lints |

## Key Files

| File | Purpose |
|------|---------|
| `packages/echo_core/lib/echo_core.dart` | Core public API barrel |
| `packages/echo_core/lib/src/assets/asset_paths.dart` | Asset directory constants |
| `packages/echo_app/lib/main.dart` | App entry (`ProviderScope`) |
| `packages/echo_app/lib/game/echo_game.dart` | Root `FlameGame` |
| `packages/echo_app/lib/game/bootstrap/game_bootstrap.dart` | Startup task pipeline |
| `packages/echo_app/lib/app/echo_application.dart` | `GameWidget` host |
| `docs/state/CURRENT_STATE.md` | Living project state |
| `docs/features/foundation/` | Foundation RFC and phase guides |

## Current Phase

**Phase 2, Step 2 — Game Bootstrap** complete. Engine startup pipeline, asset loading, fixed-resolution viewport, and empty world scaffold are in place.

## What Exists

- Melos monorepo with `echo_core` and `echo_app`
- FVM + Flutter stable
- `EchoGame` with bootstrap lifecycle
- `GameBootstrap` composable startup pipeline
- `EchoAssetLoader` category-based asset loading
- `EchoCameraConfig` fixed 1280×720 viewport
- `EchoWorld` empty typed world scaffold
- Riverpod wired at startup
- Asset directories and `AssetPaths`
- Unit and widget tests

## What Does NOT Exist Yet

- Player movement and input
- Physics
- Camera follow
- Puzzle mechanics
- Tile maps and level loading
- Audio playback
- UI overlays and menus
- Save system

## Implementation Expectations

- Respect existing architecture; extend, do not replace
- Avoid unnecessary refactoring or breaking architectural changes
- Choose long-term maintainability over quick hacks
- Document significant decisions via ADR/RFC
- Update `CURRENT_STATE.md` after changes

## Commands

```bash
melos bootstrap
melos run test:core
melos run analyze
melos run test
cd packages/echo_app && fvm flutter run
```
