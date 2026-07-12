# Contributing to Flutter Agent Template

Thank you for helping improve this reusable agent-driven Flutter foundation.

## What Belongs Here

**Include (generic, reusable):**

- Cursor rules and prompt gate logic
- Prompt templates (`.cursor/prompts/`)
- AI workflow documentation (`docs/ai/`, `docs/workflow/`)
- Doc templates and automation scripts
- Melos/CI patterns
- Generic architecture docs (core/app split)

**Exclude (project-specific):**

- Product features and domain RFCs
- Game mechanics, design lore, brand assets
- Stack-specific opinions beyond optional appendices

## ECHO Sync Policy

ECHO is the reference implementation. When agent workflow improves in ECHO:

1. Identify generic vs ECHO-specific changes
2. Port generic parts to this template via PR
3. Note the sync in the template CHANGELOG

ECHO-specific content never moves here.

## Making Changes

### Template Infrastructure (rules, prompts, scripts)

1. Branch from `main`
2. Make changes
3. Run validation: `./tools/scripts/validate_template.sh`
4. Update `docs/changelog/CHANGELOG.md`
5. Open PR with clear description

### Token Changes

If renaming tokens like `{{core_package}}`:

- Update `template.config.yaml` schema
- Update `tools/scripts/init_project.sh`
- Document migration in CHANGELOG
- Run `validate_template.sh`

Backward compatibility matters — adopters may have forked the template.

## Testing the Template

Always validate before merging:

```bash
./tools/scripts/validate_template.sh
```

This script:

1. Copies template to a temp directory
2. Runs `init_project.sh` with test names
3. Runs `melos bootstrap`, `analyze`, and `test`
4. Greps for leaked ECHO-specific references

Manual checklist:

- [ ] `melos run analyze` passes in template repo
- [ ] `melos run test` passes in template repo
- [ ] `init_project.sh --dry-run` shows expected files
- [ ] No `echo_engine`, `Echo mechanic`, or game-specific terms in generic files

## Versioning

Use semver tags on the template repo:

- `v1.0.0` — initial release
- `v1.1.0` — new prompt type or workflow doc
- `v2.0.0` — breaking token or folder structure change

## Code Style

- No `print()` in Dart code — use logging when added
- No hardcoded colors in widgets
- Core package: pure Dart only
- Match existing doc tone and structure

## Questions

Open an issue for:

- New prompt types
- Stack pack proposals (Riverpod, Bloc overlays)
- `apply_template.sh` for existing repos (Phase 3)

## Related

- [README.md](README.md) — adopter guide
- [docs/ai/AI_WORKFLOW.md](docs/ai/AI_WORKFLOW.md) — development loop
