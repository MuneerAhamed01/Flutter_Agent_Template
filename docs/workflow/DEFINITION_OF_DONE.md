# Definition of Done

A feature is **not complete** until every applicable item is checked.

## Code

- [ ] Implements RFC acceptance criteria
- [ ] Correct layer (no domain rules in UI, no Flutter in core)
- [ ] No `print()` or debug leftovers
- [ ] No unresolved `TODO` without backlog link
- [ ] `melos run analyze` passes

## Tests

- [ ] Core unit tests (if `template_core` touched)
- [ ] Use case tests (if application layer touched)
- [ ] Widget test for new screens (if UI touched)
- [ ] All tests pass: `melos run test`

## Documentation

- [ ] Feature RFC status → `Shipped`
- [ ] `docs/state/CURRENT_STATE.md` updated
- [ ] `docs/changelog/CHANGELOG.md` updated (if user-visible)
- [ ] ADR written (if architectural decision made)
- [ ] Folder README updated (if new folder created)

## Quality

- [ ] Manual smoke test on device/simulator
- [ ] No hardcoded colors (use theme tokens)
- [ ] No hardcoded user-facing strings (prepare for l10n)

## Process

- [ ] Sprint task checked off in `CURRENT_SPRINT.md`
