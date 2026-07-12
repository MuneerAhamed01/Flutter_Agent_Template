# Start Here

Read this file first. It takes under 5 minutes.

## What Is This Project?

A Flutter monorepo with agent-driven development standards.

## Non-Negotiable Architecture Rule

```
template_core  →  pure Dart, all domain logic, zero Flutter imports
template_app   →  Flutter UI only, renders core state
```

If you break this boundary, stop and fix it before continuing.

## Monorepo Map

```
packages/
  template_core/    Domain logic, models, business rules
  template_app/     UI, navigation, storage, analytics
docs/                  Source of truth for humans and AI
.cursor/rules/         AI behavior rules (read automatically)
```

## Read Next (in order)

1. [architecture/OVERVIEW.md](architecture/OVERVIEW.md) — layer diagram
2. [architecture/FOLDER_STRUCTURE.md](architecture/FOLDER_STRUCTURE.md) — repo tree and ownership
3. [vision/PRODUCT_VISION.md](vision/PRODUCT_VISION.md) — product direction
4. [state/CURRENT_STATE.md](state/CURRENT_STATE.md) — what exists right now
5. [workflow/DEFINITION_OF_DONE.md](workflow/DEFINITION_OF_DONE.md) — when is work complete?

## Before You Write Code

- [ ] Read the relevant feature RFC in `docs/features/` (or create one)
- [ ] Confirm which layer you are changing (core / app / docs)
- [ ] Check [DOC_UPDATE_MATRIX.md](workflow/DOC_UPDATE_MATRIX.md) for required doc updates

## Key Commands

```bash
melos bootstrap
melos run test:core      # fast — no Flutter needed
melos run analyze
cd packages/template_app && flutter run
```

## For AI Agents

See [AGENTS.md](../AGENTS.md) and [ai/AI_WORKFLOW.md](ai/AI_WORKFLOW.md).
