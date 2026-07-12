# Folder Structure

```
.
├── AGENTS.md                 # AI agent onboarding
├── melos.yaml                # Monorepo scripts
├── template.config.yaml      # Token config for init script
├── .cursor/
│   ├── rules/                # Cursor AI rules (auto-loaded)
│   └── prompts/              # Prompt templates
├── docs/
│   ├── 00-START-HERE.md
│   ├── ai/                   # AI workflow docs
│   ├── architecture/         # Layer diagrams
│   ├── decisions/            # ADRs
│   ├── features/             # Feature RFCs
│   ├── folders/              # Folder ownership docs
│   ├── sprints/              # Active sprint
│   ├── state/                # CURRENT_STATE (living doc)
│   ├── templates/            # Doc templates
│   ├── vision/               # Product vision
│   └── workflow/             # DoD, doc matrix, development
├── packages/
│   ├── template_core/     # Pure Dart domain package
│   │   ├── lib/
│   │   │   ├── template_core.dart   # Public barrel
│   │   │   └── src/                    # Internal implementation
│   │   └── test/unit/
│   └── template_app/      # Flutter app
│       ├── lib/
│       │   ├── main.dart
│       │   └── features/
│       └── test/
│           ├── unit/
│           └── widget/
└── tools/
    └── scripts/              # init_project.sh, check_docs.sh
```

## Ownership

| Path | Owner doc |
|------|-----------|
| `packages/template_core/` | [folders/template_core.md](../folders/template_core.md) |
| `packages/template_app/` | [folders/template_app.md](../folders/template_app.md) |

## Related

- [OVERVIEW.md](OVERVIEW.md)
