# AI Prompt Guide

## Required Fields

Every task prompt must include:

| Field | Example |
|-------|---------|
| **Scope** | `packages/template_core/lib/src/` |
| **Layer** | `core` |
| **Reference** | `docs/features/my-feature/RFC.md` |
| **Do NOT** | `No Flutter imports; no UI changes` |
| **Acceptance** | `Unit tests pass; model serializes to JSON` |
| **Docs** | `CURRENT_STATE.md, RFC → Shipped` |

## Prompt Templates

Copy from [`.cursor/prompts/`](../../.cursor/prompts/):

| Template | Use when |
|----------|----------|
| `feature.md` | Implementing a new feature |
| `bug.md` | Fixing a bug |
| `refactor.md` | Refactoring without behavior change |
| `documentation.md` | Doc-only updates |
| `architecture.md` | ADR or RFC planning (no code) |
| `planning.md` | Sprint/roadmap planning |
| `testing.md` | Adding or fixing tests |
| `research.md` | Explore codebase, read-only |

## Examples by Layer

### Core

```
Scope: packages/template_core/lib/src/greeting.dart
Layer: core
Reference: docs/features/greeting/RFC.md
Do NOT: Flutter imports; UI types
Acceptance: Greeting unit tests pass; exported via template_core.dart
Docs: CURRENT_STATE.md, RFC → Shipped
```

### App

```
Scope: packages/template_app/lib/features/home/presentation/
Layer: app
Reference: docs/features/greeting/RFC.md
Do NOT: Domain logic in widgets
Acceptance: Home screen renders greeting from core; widget test passes
Docs: CURRENT_STATE.md
```

### Docs only

```
Scope: docs/vision/PRODUCT_VISION.md
Layer: docs
Reference: docs/sprints/CURRENT_SPRINT.md
Do NOT: Code changes
Acceptance: Vision reflects current sprint goals
Docs: CURRENT_STATE.md
```

## Related

- [AI_WORKFLOW.md](AI_WORKFLOW.md)
- [AI_REVIEW_CHECKLIST.md](AI_REVIEW_CHECKLIST.md)
