# Architecture Overview

## Layer Diagram

```mermaid
flowchart TB
  subgraph app ["echo_app (Flutter + Flame)"]
    Shell[App Shell / Overlays]
    Game[EchoGame / Components]
    UC[Use Cases]
    Infra[Infrastructure]
  end
  subgraph core ["echo_core (Pure Dart)"]
    Domain[Domain Models]
    Rules[Business Rules]
    Assets[AssetPaths]
  end
  Shell --> Game
  Shell --> UC
  Game --> Domain
  Game --> Assets
  UC --> Domain
  UC --> Rules
  Infra --> UC
```

## Rules

| Layer | Package | May import |
|-------|---------|------------|
| Core | `echo_core` | Dart stdlib, pure Dart packages |
| App | `echo_app` | Flutter, Flame, Riverpod, `echo_core`, app infra |

## Forbidden

- Flutter imports in `echo_core`
- Domain/business rules in widgets or Flame components
- Direct `echo_core/src/` imports — use barrel export

## Related

- [FOLDER_STRUCTURE.md](FOLDER_STRUCTURE.md)
- [TECHNOLOGY_STACK.md](TECHNOLOGY_STACK.md)
- [../decisions/0001-template-monorepo.md](../decisions/0001-template-monorepo.md)
- [../decisions/0002-game-foundation-flame-riverpod.md](../decisions/0002-game-foundation-flame-riverpod.md)
