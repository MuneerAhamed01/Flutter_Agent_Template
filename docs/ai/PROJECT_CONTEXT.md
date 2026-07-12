# Project Context

> **Fill this in after running `init_project.sh`.** This is the single-page context agents read before coding.

## Project

**Name:** Template Project

**Description:** A Flutter monorepo with agent-driven development standards.

## Architecture

```
packages/template_core/   Pure Dart — domain logic
packages/template_app/    Flutter — UI shell
```

## Key Packages

| Package | Role |
|---------|------|
| `template_core` | Domain models, business rules, pure Dart |
| `template_app` | Flutter UI, navigation, infrastructure |

## Tech Stack

| Layer | Technology |
|-------|------------|
| Core | Pure Dart |
| App | Flutter |
| Monorepo | Melos |
| State management | _[e.g. Riverpod, Bloc — fill in]_ |
| Navigation | _[e.g. go_router — fill in]_ |

## Key Files

| File | Purpose |
|------|---------|
| `packages/template_core/lib/template_core.dart` | Core public API barrel |
| `packages/template_app/lib/main.dart` | App entry point |
| `docs/state/CURRENT_STATE.md` | Living project state |
| `docs/features/` | Feature RFCs |

## Current Phase

**Foundation** — template initialized, ready for first feature RFC.

## What Exists

- Melos monorepo with `template_core` and `template_app`
- Agent rules in `.cursor/rules/`
- Prompt templates in `.cursor/prompts/`
- Documentation workflow (RFC → implement → CURRENT_STATE)

## What Does NOT Exist Yet

- [ ] Product features beyond skeleton
- [ ] Navigation graph
- [ ] Persistence layer
- [ ] CI secrets / deployment

## Commands

```bash
melos bootstrap
melos run test:core
melos run analyze
melos run test
```
