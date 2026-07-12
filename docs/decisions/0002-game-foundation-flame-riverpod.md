# ADR 0002: Game Foundation with Flame and Riverpod

**Status:** Accepted  
**Date:** 2026-07-12  
**Phase:** 2 — Foundation (Step 1)

## Context

ECHO is a commercial 2D atmospheric sci-fi puzzle-platformer. We need a project foundation that:

- Compiles and runs immediately with an empty game canvas
- Separates pure domain logic from rendering
- Scales to player, camera, puzzles, audio, UI, and persistence
- Avoids premature abstractions

## Decision

1. **Keep the Melos monorepo** with `echo_core` (pure Dart) and `echo_app` (Flutter + Flame).
2. **Use Flame** as the game engine inside `echo_app/lib/game/`.
3. **Use Riverpod** at the Flutter shell layer for dependency injection and future overlay/UI state.
4. **Centralize asset directory constants** in `echo_core` (`AssetPaths`); register bundles in `echo_app/pubspec.yaml`.
5. **Minimal `EchoGame`** extending `FlameGame` with a black background — no gameplay systems yet.

## Rationale

### Why monorepo + echo_core?

Puzzle rules, level progression, and save models are platform-agnostic. Keeping them in pure Dart enables fast unit tests without Flutter bindings and prevents game logic from leaking into widgets.

### Why Flame inside echo_app (not a third package)?

Flame depends on Flutter. A separate `echo_engine` package is justified when multiple apps share engine code or when engine boundaries need independent versioning. At foundation stage, a `lib/game/` module inside `echo_app` is simpler and matches the template's app-layer role.

### Why Riverpod now?

The shell will soon need providers for settings, save state, and overlay UI. Wiring `ProviderScope` at startup costs little and avoids a later refactor of `main.dart`.

### Why not implement features yet?

Phase 2 Step 1 scope is foundation only. Player, physics, camera, and puzzles belong in subsequent RFCs.

## Consequences

**Positive**

- Clear layer boundaries from day one
- Asset paths are documented and testable before any sprites exist
- `GameWidget` is the single entry to the game loop

**Negative**

- Flame-specific code lives in `echo_app`; extracting an engine package later requires a deliberate migration

## Related

- [../architecture/OVERVIEW.md](../architecture/OVERVIEW.md)
- [../features/foundation/RFC.md](../features/foundation/RFC.md)
