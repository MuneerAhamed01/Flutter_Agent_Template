# AI Workflow

End-to-end loop for AI-assisted development.

```mermaid
flowchart LR
  Sprint[CURRENT_SPRINT] --> RFC[Feature RFC]
  RFC --> Prompt[Prompt with template]
  Prompt --> Implement[Implement in layer]
  Implement --> Test[analyze + test]
  Test --> Docs[Update docs]
  Docs --> Review[AI_REVIEW_CHECKLIST]
  Review --> Done[DoD complete]
```

## Step 1 — Pick Work

Read [CURRENT_SPRINT.md](../sprints/CURRENT_SPRINT.md) and [CURRENT_STATE.md](../state/CURRENT_STATE.md).

## Step 2 — Plan (if needed)

- New feature → copy [RFC template](../features/_template/RFC.md)
- Architecture change → copy [ADR template](../templates/ADR.md)
- Large scope → use Cursor Plan mode

## Step 3 — Prompt

Use a template from `.cursor/prompts/`. Include all required fields per [AI_PROMPT_GUIDE.md](AI_PROMPT_GUIDE.md).

## Step 4 — Implement

Order: **core first**, then app, then docs.

```
melos run test:core     # fast feedback during core work
melos run analyze       # before finishing
melos run test          # full suite
```

## Step 5 — Update Docs

Mandatory: `CURRENT_STATE.md`

See [DOC_UPDATE_MATRIX.md](../workflow/DOC_UPDATE_MATRIX.md) and [DOC_AUTOMATION.md](../workflow/DOC_AUTOMATION.md).

## Step 6 — Review

Run [AI_REVIEW_CHECKLIST.md](AI_REVIEW_CHECKLIST.md).

## Step 7 — Close

- Mark RFC `Shipped`
- Check sprint task in `CURRENT_SPRINT.md`
- Update backlog if item completed

## Cursor Rules

Auto-loaded from `.cursor/rules/` — no manual setup required.

## Related

- [AI_COLLABORATION.md](AI_COLLABORATION.md)
- [../workflow/DEVELOPMENT.md](../workflow/DEVELOPMENT.md)
