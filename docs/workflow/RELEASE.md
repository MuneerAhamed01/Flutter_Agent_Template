# Release Process

## Pre-Release

1. All sprint tasks for release marked done
2. `melos run analyze && melos run test` green
3. `CURRENT_STATE.md` updated
4. `CHANGELOG.md` updated with user-visible changes

## Release Steps

1. Bump version in `packages/template_app/pubspec.yaml`
2. Tag: `git tag vX.Y.Z`
3. Build and distribute per your platform (App Store, Play Store, etc.)

## Post-Release

1. Update `CURRENT_STATE.md` with release notes
2. Start next sprint in `CURRENT_SPRINT.md`
