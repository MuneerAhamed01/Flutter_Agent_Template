# RFC: Phase 2 — Project Foundation

**Status:** Implemented  
**Layer:** core + app  
**Phase:** 2, Step 1

## Summary

Establish a scalable Flutter + Flame foundation for ECHO: monorepo initialization, dependencies, asset loading, minimal `EchoGame`, and a black-screen launch target.

## Scope

### In scope

- Initialize project from template (`echo_core`, `echo_app`)
- Add Flame, Riverpod, Flutter Lints
- Configure FVM (pre-existing)
- Asset directory structure and `AssetPaths` constants
- `EchoGame` + `GameWidget` black screen
- Widget and unit tests
- Documentation and ADR

### Out of scope

- Player, physics, camera, puzzles, audio, UI, menus, save system, Firebase

## Acceptance Criteria

- [x] `melos run analyze` passes with no issues
- [x] `melos run test` passes
- [x] App launches and shows empty black Flame canvas
- [x] Asset roots registered for future content
- [x] `CURRENT_STATE.md` updated

## Implementation

| Area | Path |
|------|------|
| Game class | `packages/echo_app/lib/game/echo_game.dart` |
| Riverpod | `packages/echo_app/lib/game/game_providers.dart` |
| App shell | `packages/echo_app/lib/app/echo_application.dart` |
| Entry | `packages/echo_app/lib/main.dart` |
| Asset constants | `packages/echo_core/lib/src/assets/asset_paths.dart` |
| Assets | `packages/echo_app/assets/{images,audio,levels}/` |

## Related

- [README.md](README.md)
- [../../decisions/0002-game-foundation-flame-riverpod.md](../../decisions/0002-game-foundation-flame-riverpod.md)
