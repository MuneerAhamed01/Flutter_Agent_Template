# Architecture Overview

## Layer Diagram

```mermaid
flowchart TB
  subgraph app ["template_app (Flutter)"]
    UI[Presentation / Widgets]
    UC[Use Cases]
    Infra[Infrastructure]
  end
  subgraph core ["template_core (Pure Dart)"]
    Domain[Domain Models]
    Rules[Business Rules]
  end
  UI --> UC
  UC --> Domain
  UC --> Rules
  Infra --> UC
```

## Rules

| Layer | Package | May import |
|-------|---------|------------|
| Core | `template_core` | Dart stdlib, pure Dart packages |
| App | `template_app` | Flutter, `template_core`, app infra |

## Forbidden

- Flutter imports in `template_core`
- Domain/business rules in widgets
- Direct `template_core/src/` imports — use barrel export

## Related

- [FOLDER_STRUCTURE.md](FOLDER_STRUCTURE.md)
- [../decisions/0001-template-monorepo.md](../decisions/0001-template-monorepo.md)
