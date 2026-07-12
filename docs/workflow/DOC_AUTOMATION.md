# Documentation Automation

What gets updated after every change. The machine-readable version is [DOC_UPDATE_MATRIX.md](DOC_UPDATE_MATRIX.md).

## After Every Feature

1. Code + tests pass (`melos run analyze && melos run test`)
2. `docs/state/CURRENT_STATE.md` — **mandatory**
3. Feature RFC → `Shipped`
4. `docs/changelog/CHANGELOG.md` — if user-visible
5. `docs/sprints/CURRENT_SPRINT.md` — check off task

## After Core API Change

- `docs/architecture/OVERVIEW.md`
- `packages/template_core/README.md`
- ADR if breaking

## After Architecture Decision

- New ADR in `docs/decisions/`
- `architecture/FOLDER_STRUCTURE.md` if boundaries change

## After Design Token Change

- Theme README in app package

## CI Automation

`tools/scripts/check_docs.sh` — fails if code changes without `CURRENT_STATE.md` update.

## Related

- [DOC_UPDATE_MATRIX.md](DOC_UPDATE_MATRIX.md)
- [DEFINITION_OF_DONE.md](DEFINITION_OF_DONE.md)
- [../ai/AI_WORKFLOW.md](../ai/AI_WORKFLOW.md)
