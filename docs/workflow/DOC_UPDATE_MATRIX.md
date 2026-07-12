# Documentation Update Matrix

After every implementation, update the required docs.

| Change Type | Required Updates |
|-------------|------------------|
| **New feature** | Feature RFC, feature README, `CURRENT_STATE.md`, `CHANGELOG.md` (if user-visible) |
| **Core API change** | `architecture/OVERVIEW.md`, `template_core/README.md`, ADR if breaking |
| **New dependency** | ADR, `CURRENT_STATE.md`, `architecture/TECHNOLOGY_STACK.md` |
| **Product vision change** | `vision/PRODUCT_VISION.md`, `CURRENT_STATE.md` |
| **Design token change** | Theme README, `CURRENT_STATE.md` |
| **New standard** | `docs/standards/`, `CURRENT_STATE.md` |
| **Bug fix** | `CHANGELOG.md` if shipped |
| **Refactor (no behavior change)** | Folder README if structure changed |
| **Sprint task done** | `sprints/CURRENT_SPRINT.md` checkbox |
| **Release** | `CHANGELOG.md`, `CURRENT_STATE.md` |
| **New folder** | `docs/folders/<name>.md` |
| **Architectural decision** | New ADR in `docs/decisions/` |

## Post-Implementation Checklist

```
1. Code + tests pass
2. Update CURRENT_STATE.md (mandatory)
3. Update feature RFC status
4. Update CHANGELOG.md if user-visible
5. Write ADR if decision was made
6. Run melos analyze && melos test
```
