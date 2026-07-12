# AGENTS.md — AI Agent Onboarding

> Read this before writing any code in this repository.

## Project

A Flutter monorepo with agent-driven development standards.

## Hard Constraints

1. **NEVER import Flutter in `packages/template_core`** — it is pure Dart
2. **NEVER put domain/business rules in Flutter widgets or controllers** — use `template_core`
3. **ALWAYS read `docs/00-START-HERE.md` first**
4. **ALWAYS update `docs/state/CURRENT_STATE.md` after changes**
5. **ALWAYS write core package tests when touching `template_core`**
6. **NEVER create folders without updating `docs/folders/`**
7. **NEVER make architectural changes without an ADR**

## Read Order (5 minutes)

1. This file (AGENTS.md)
2. `docs/00-START-HERE.md`
3. `docs/ai/PROJECT_CONTEXT.md` — consolidated AI context
4. `docs/vision/PRODUCT_VISION.md`
5. `docs/state/CURRENT_STATE.md`
6. Relevant feature RFC or folder doc

## AI Knowledge Base

Full AI docs in `docs/ai/`:

| Doc | Purpose |
|-----|---------|
| [PROJECT_CONTEXT.md](docs/ai/PROJECT_CONTEXT.md) | Project summary and key files |
| [AI_COLLABORATION.md](docs/ai/AI_COLLABORATION.md) | How to work with AI |
| [AI_PROMPT_GUIDE.md](docs/ai/AI_PROMPT_GUIDE.md) | Prompt templates and examples |
| [AI_REVIEW_CHECKLIST.md](docs/ai/AI_REVIEW_CHECKLIST.md) | Pre-merge review |
| [AI_WORKFLOW.md](docs/ai/AI_WORKFLOW.md) | End-to-end dev loop |

## Monorepo Map

```
packages/template_core/   Pure Dart — domain logic, models, rules
packages/template_app/    Flutter — widgets, navigation, infrastructure
docs/                        Source of truth
.cursor/rules/               AI behavior rules (read automatically)
```

## Prompt Standards

Every task prompt should include:

```
Scope: [files/areas to change]
Layer: [core | app | docs]
Reference: [RFC, ADR, or doc link]
Do NOT: [explicit exclusions]
Acceptance: [testable criteria]
Docs: [from DOC_UPDATE_MATRIX]
```

## Layer Rules

| Layer | Location | Contains |
|-------|----------|----------|
| Core | `packages/template_core/` | Domain models, business rules |
| Application | `packages/template_app/lib/application/` | Use cases |
| Presentation | `packages/template_app/lib/features/*/presentation/` | Widgets, controllers |
| Infrastructure | `packages/template_app/lib/infrastructure/` | Storage, analytics |

## Common Mistakes to Avoid

- Putting domain logic in a Widget
- Using `print()` instead of a logger
- Hardcoding colors instead of theme tokens
- Creating god-object services — use use cases
- Importing `template_core/src/` directly — use barrel `template_core.dart`
- Skipping doc updates after implementation

## Commands

```bash
melos bootstrap
melos run test:core     # Fast — no Flutter
melos run analyze
melos run test
cd packages/template_app && flutter run
```

## Definition of Done

See `docs/workflow/DEFINITION_OF_DONE.md` — feature is not complete until all items checked.

## If Undocumented

Stop. Draft an ADR or RFC before implementing.
