# Pull Request Workflow

Optional for solo development; **required** before adding collaborators.

## When to Use PRs

| Situation | PR? |
|-----------|-----|
| Solo dev, small fix on `main` | Optional |
| Feature branch with RFC | Recommended |
| Before adding team members | Required going forward |
| Core API or architecture change | Required (needs ADR review) |

## Branch Naming

```
feature/<name>    # new feature (matches RFC name)
fix/<name>        # bug fix
docs/<name>       # documentation only
```

## PR Title Format

```
<type>(<layer>): <short description>

Types: feat | fix | docs | refactor | test | chore
Layers: core | app | docs | infra
```

Examples:
- `feat(core): add greeting model`
- `fix(app): crash on startup`
- `docs(docs): update CURRENT_STATE`

## PR Body Template

```markdown
## Summary
- [1-3 bullet points]

## Layer
core | app | docs | both

## Reference
- RFC: docs/features/<name>/RFC.md
- ADR: docs/decisions/XXXX-<name>.md (if applicable)

## Test Plan
- [ ] melos run analyze
- [ ] melos run test
- [ ] Manual QA: [describe]

## Docs Updated
- [ ] CURRENT_STATE.md
- [ ] CHANGELOG.md (if user-visible)
- [ ] Other: [list]
```

## Review Checklist

Reviewer (or self-review) confirms [DEFINITION_OF_DONE.md](DEFINITION_OF_DONE.md):

- Correct layer — no domain rules in UI, no Flutter in core
- Tests pass
- Docs updated per [DOC_UPDATE_MATRIX.md](DOC_UPDATE_MATRIX.md)
- No hardcoded colors or user-facing strings

## Merge Policy

- `main` must always be green (CI passing)
- Squash merge preferred for feature branches
- Delete branch after merge

## Related

- [DEVELOPMENT.md](DEVELOPMENT.md) — daily workflow
- [DEFINITION_OF_DONE.md](DEFINITION_OF_DONE.md)
