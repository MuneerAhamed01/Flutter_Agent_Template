# Technology Stack

## Runtime

| Technology | Version | Package / Tool | Purpose |
|------------|---------|----------------|---------|
| Flutter | stable (FVM) | `.fvmrc` | UI shell, platform embedding |
| Dart | ^3.12.0 | SDK constraint | Language runtime |
| Flame | ^1.37.0 | `echo_app` | 2D game engine |
| Riverpod | ^3.3.2 | `echo_app` | App-level state and DI |
| Flutter Lints | ^6.0.0 | `echo_app` | Static analysis |
| Lints | ^6.0.0 | `echo_core` | Pure Dart analysis |
| Melos | ^6.3.0 | workspace root | Monorepo orchestration |
| FVM | — | `.fvm/` | Pinned Flutter SDK |

## Planned (later phases)

| Technology | Phase | Purpose |
|------------|-------|---------|
| Flame Audio | Audio | Music and SFX |
| Tiled | World | Level authoring |
| Rive | UI / FX | Animated assets |
| Firebase | Backend | Analytics, remote config (TBD) |
| Persistence | Save system | Progress and settings |

## Layer Mapping

| Concern | Location | Technology |
|---------|----------|------------|
| Domain rules | `echo_core` | Pure Dart |
| Game loop & rendering | `echo_app/lib/game/` | Flame |
| App shell & overlays | `echo_app/lib/app/` | Flutter + Riverpod |
| Assets | `echo_app/assets/` | Flutter asset bundle |

## Related

- [OVERVIEW.md](OVERVIEW.md)
- [../decisions/0002-game-foundation-flame-riverpod.md](../decisions/0002-game-foundation-flame-riverpod.md)
