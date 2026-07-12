# AI Collaboration Guide

How to work with AI (Cursor) on Template Project effectively.

## Before Starting a Task

1. Read [PROJECT_CONTEXT.md](PROJECT_CONTEXT.md) or [AGENTS.md](../../AGENTS.md)
2. Check [CURRENT_STATE.md](../state/CURRENT_STATE.md) — what exists
3. Check [CURRENT_SPRINT.md](../sprints/CURRENT_SPRINT.md) — active priorities
4. Find or create an RFC in `docs/features/` for new work

## When AI Must Stop and Ask

- Architectural decision not covered by an ADR
- New top-level folder or package
- New dependency with layer impact
- Core domain behavior change
- Ambiguous acceptance criteria

## Handoff Format

Every implementation prompt should include:

```
Scope: [files/areas]
Layer: [core | app | docs]
Reference: [RFC or ADR link]
Do NOT: [explicit exclusions]
Acceptance: [testable criteria]
Docs: [from DOC_UPDATE_MATRIX]
```

See [AI_PROMPT_GUIDE.md](AI_PROMPT_GUIDE.md) and `.cursor/prompts/`.

## What AI Should Do After Implementing

1. Run `melos run analyze && melos run test`
2. Update `docs/state/CURRENT_STATE.md`
3. Update docs per [DOC_UPDATE_MATRIX.md](../workflow/DOC_UPDATE_MATRIX.md)
4. Self-review with [AI_REVIEW_CHECKLIST.md](AI_REVIEW_CHECKLIST.md)

## What AI Must Never Do

- Invent architecture not in ADRs
- Skip tests for core package changes
- Hardcode colors or use `print()`
- Import `template_core/src/` directly
- Create undocumented folders

## Solo Dev Tips

- Use Plan mode for large scope; Agent mode for implementation
- Keep tasks layer-scoped (core first, then app)
- Prefer small PRs aligned with RFCs
