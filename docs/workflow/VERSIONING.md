# Versioning

## Packages

- `echo_core` and `echo_app` use independent semver in `pubspec.yaml`
- Bump minor for new features, patch for fixes

## App Releases

- App version: `MAJOR.MINOR.PATCH+BUILD` in `echo_app/pubspec.yaml`
- Document user-visible changes in `docs/changelog/CHANGELOG.md`

## Template Repo

The Flutter_Agent_Template itself uses semver tags (`v1.0.0`) independent of adopters.
