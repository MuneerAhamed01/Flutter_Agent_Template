# template_app

Flutter application shell. Presentation and infrastructure only.

## Rules

- No domain/business rules in widgets
- Import core via `package:template_core/template_core.dart`
- Feature structure under `lib/features/`

## Key Files

| File | Purpose |
|------|---------|
| `lib/main.dart` | App entry point |
| `lib/features/home/` | Example feature |

## Commands

```bash
melos run test:app
cd packages/template_app && flutter run
```
