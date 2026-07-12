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
│   ├── echo_core/     # Pure Dart domain package
│   │   ├── lib/
│   │   │   ├── echo_core.dart   # Public barrel
│   │   │   └── src/                    # Internal implementation
│   │   └── test/unit/
│   └── echo_app/      # Flutter + Flame app
│       ├── assets/                  # images, audio, levels
│       ├── lib/
│       │   ├── main.dart
│       │   ├── app/                 # Flutter shell
│       │   └── game/                # Flame game loop
│       └── test/
│           ├── unit/
│           └── widget/
└── tools/
    └── scripts/              # init_project.sh, check_docs.sh
```

## Ownership

| Path | Owner doc |
|------|-----------|
| `packages/echo_core/` | [folders/echo_core.md](../folders/echo_core.md) |
| `packages/echo_app/` | [folders/echo_app.md](../folders/echo_app.md) |

## Related

- [OVERVIEW.md](OVERVIEW.md)
