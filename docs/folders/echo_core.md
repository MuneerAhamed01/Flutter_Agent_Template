# echo_core

Pure Dart package containing ECHO domain logic and shared constants.

## Rules

- No Flutter imports
- Export public API via `lib/echo_core.dart`
- Unit tests in `test/unit/`

## Key Files

| File | Purpose |
|------|---------|
| `lib/echo_core.dart` | Public barrel export |
| `lib/src/assets/asset_paths.dart` | Asset directory path constants |
| `lib/src/level/` | Level definition, TMX parser, collision, spawns |
| `lib/src/puzzle/` | Puzzle controller, events, rules, echo mechanic state |
| `lib/src/player/` | Player movement system and state machine |

## Commands

```bash
melos run test:core
```
