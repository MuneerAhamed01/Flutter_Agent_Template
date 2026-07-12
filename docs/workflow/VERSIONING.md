# Versioning

## Packages

- `template_core` and `template_app` use independent semver in `pubspec.yaml`
- Bump minor for new features, patch for fixes

## App Releases

- App version: `MAJOR.MINOR.PATCH+BUILD` in `template_app/pubspec.yaml`
- Document user-visible changes in `docs/changelog/CHANGELOG.md`

## Template Repo

The Flutter_Agent_Template itself uses semver tags (`v1.0.0`) independent of adopters.
