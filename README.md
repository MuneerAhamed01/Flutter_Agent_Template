# ECHO CORE GAME

A commercial-quality **2D atmospheric sci-fi puzzle-platformer** built with Flutter and Flame. Inspired by Limbo, INSIDE, Little Nightmares, and Planet of Lana — ECHO emphasizes environmental storytelling, exploration, and carefully designed puzzles over combat.

## What This Is

ECHO is a long-term commercial game project with an agent-driven development workflow:

- **Layer separation** — pure Dart domain logic in `echo_core`, rendering and game loop in `echo_app`
- **Living docs** — `CURRENT_STATE.md`, RFCs, ADRs, sprint tracking
- **Prompt discipline** — typed AI prompts enforced via `.cursor/rules/65-prompt-gate.mdc`
- **Quality gates** — melos analyze/test, doc check script, CI workflow

## Architecture

```mermaid
flowchart TB
  subgraph app [echo_app - Flutter + Flame]
    Game[EchoGame / Components]
    Shell[Flutter Shell / UI]
  end
  subgraph core [echo_core - Pure Dart]
    Domain[Domain Models]
    Rules[Puzzle Rules]
  end
  Game --> Domain
  Game --> Rules
  Shell --> Game
```

| Package | Role |
|---------|------|
| `echo_core` | Pure Dart — domain models, puzzle rules, shared constants |
| `echo_app` | Flutter + Flame — game loop, rendering, assets, input, audio, UI |

## Current Phase

**Phase 2 — Game Foundation.** Bootstrap, asset loading, fixed-resolution viewport, and world scaffold are in place. Gameplay systems (player, physics, puzzles, audio, save) are not yet implemented.

See [docs/state/CURRENT_STATE.md](docs/state/CURRENT_STATE.md) for the full status.

## Quick Start

### Prerequisites

- Flutter SDK (stable) — project uses [FVM](https://fvm.app/)
- [Melos](https://melos.invertase.dev/): `dart pub global activate melos`

### Setup

```bash
git clone <your-repo-url> echo-core
cd echo-core

melos bootstrap
melos run analyze
melos run test
```

### Run the Game

```bash
cd packages/echo_app
fvm flutter run
```

## AI-Assisted Development

Open in Cursor, read [AGENTS.md](AGENTS.md), then use a prompt template from `.cursor/prompts/`:

```
Feature name: Player movement scaffold
Layer: app
Reference: docs/features/foundation/RFC.md
Scope: packages/echo_app/lib/game/
Do NOT: Core package changes; no puzzle logic yet
Acceptance: Player component renders; unit test passes
Docs: CURRENT_STATE.md
```

## Key Paths

| Path | Purpose |
|------|---------|
| `AGENTS.md` | AI agent onboarding (read first) |
| `docs/00-START-HERE.md` | Contributor entry point |
| `docs/ai/PROJECT_CONTEXT.md` | Consolidated project context for AI |
| `docs/state/CURRENT_STATE.md` | Living project state |
| `docs/features/foundation/` | Foundation RFC and phase guides |
| `packages/echo_app/lib/game/` | Flame game loop and systems |
| `.cursor/rules/` | Auto-loaded Cursor rules |
| `.cursor/prompts/` | Typed prompt templates |

## Commands

```bash
melos bootstrap           # Install all package dependencies
melos run test:core       # Fast — pure Dart, no Flutter
melos run test:app        # Flutter widget and unit tests
melos run analyze         # Static analysis
melos run test            # Full test suite
```

## Documentation

- [Product vision](docs/vision/PRODUCT_VISION.md)
- [Architecture overview](docs/architecture/OVERVIEW.md)
- [Technology stack](docs/architecture/TECHNOLOGY_STACK.md)
- [Contributing](CONTRIBUTING.md)

## License

MIT — see [LICENSE](LICENSE).
