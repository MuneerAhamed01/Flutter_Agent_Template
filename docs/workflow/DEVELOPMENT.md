# Development Workflow

## Daily Loop

1. Read `docs/state/CURRENT_STATE.md`
2. Pick task from `docs/sprints/CURRENT_SPRINT.md`
3. If new feature → write/update RFC in `docs/features/`
4. Implement in correct layer (core first, then app)
5. Write tests
6. Update docs per [DOC_UPDATE_MATRIX.md](DOC_UPDATE_MATRIX.md)
7. Run `melos run analyze && melos run test`
8. Check [DEFINITION_OF_DONE.md](DEFINITION_OF_DONE.md)

## Branch Strategy (Solo Dev)

- `main` — stable, always green
- `feature/<name>` — feature work
- Merge to main when DoD satisfied

## AI-Assisted Development

When prompting Cursor:

```
Scope: [what to change]
Layer: [core | app | docs]
Reference: [link to RFC or ADR]
Do NOT: [explicit exclusions]
Acceptance: [testable criteria]
Docs: [list from DOC_UPDATE_MATRIX]
```

## Commands

```bash
melos bootstrap          # After clone or pubspec changes
melos run analyze        # Before every commit
melos run test:core      # Fast feedback
melos run test:app       # Flutter tests
melos run format         # Auto-format
```

## Adding a New Feature

1. Copy `docs/features/_template/RFC.md`
2. Fill in acceptance criteria
3. Get RFC to `Status: In Progress`
4. Implement core logic + tests first
5. Implement UI projection
6. Mark RFC `Status: Shipped`
7. Update CURRENT_STATE.md
