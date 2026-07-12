# Contributing to ECHO CORE GAME

Thank you for helping build ECHO. This is a long-term commercial game project — prioritize maintainability, testability, and clear layer boundaries over short-term speed.

## Architecture Rules

1. **`echo_core` is pure Dart** — never import Flutter or Flame
2. **No domain or puzzle logic in widgets or Flame components** — domain truth lives in `echo_core`
3. **Game loop code lives in** `packages/echo_app/lib/game/`
4. **RFC before feature code** — undocumented work stops until an RFC or ADR exists
5. **Update `docs/state/CURRENT_STATE.md`** after every meaningful change

Read [AGENTS.md](AGENTS.md) and [docs/00-START-HERE.md](docs/00-START-HERE.md) before your first contribution.

## Development Workflow

1. Branch from `main`
2. Read or create the relevant RFC in `docs/features/`
3. Use a typed prompt from `.cursor/prompts/` for AI-assisted work
4. Implement within the correct layer (core / app / docs)
5. Run quality checks:

```bash
melos bootstrap
melos run analyze
melos run test
./tools/scripts/check_docs.sh
```

6. Update docs per [DOC_UPDATE_MATRIX.md](docs/workflow/DOC_UPDATE_MATRIX.md)
7. Open a PR using [PULL_REQUEST.md](docs/workflow/PULL_REQUEST.md) guidelines

## Architectural Decisions

Significant design changes require an ADR in `docs/decisions/` before implementation. Copy the format from an existing ADR (e.g. `0002-game-foundation-flame-riverpod.md`).

## Code Style

- No `print()` in Dart code — use logging when added
- No hardcoded colors in Flutter UI — use theme tokens
- Match existing naming and file structure
- Keep classes focused on one responsibility
- Write tests for `echo_core` changes

## Definition of Done

See [DEFINITION_OF_DONE.md](docs/workflow/DEFINITION_OF_DONE.md). A feature is not complete until analyze, tests, and required doc updates all pass.

## Questions

Open an issue for:

- New gameplay systems or mechanics (start with an RFC)
- Architectural proposals
- Tooling or CI improvements

## Related

- [README.md](README.md) — project overview and quick start
- [docs/ai/AI_WORKFLOW.md](docs/ai/AI_WORKFLOW.md) — end-to-end development loop
- [docs/ai/AI_REVIEW_CHECKLIST.md](docs/ai/AI_REVIEW_CHECKLIST.md) — pre-merge review
