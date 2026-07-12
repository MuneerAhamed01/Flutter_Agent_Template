# Flutter Agent Template

A reusable **agent-driven development** foundation for Flutter monorepos. Born from the [Echo Puzzle](https://github.com/) project (ECHO repo), this template extracts the AI workflow, documentation system, and layer architecture — without any product-specific game code.

## What This Is

This is **not** a feature-rich app starter. It is an **operating system** for building Flutter apps with AI agents (Cursor):

- **Prompt gate** — typed prompts enforced via `.cursor/rules/65-prompt-gate.mdc`
- **Living docs** — `CURRENT_STATE.md`, RFCs, ADRs, sprint tracking
- **Layer separation** — pure Dart core + Flutter app shell
- **Quality gates** — melos analyze/test, doc check script, CI workflow

## Philosophy

1. **RFC before code** — undocumented work stops until an RFC or ADR exists
2. **Prompt discipline** — every task uses a template from `.cursor/prompts/`
3. **Layer boundaries** — domain logic in `template_core`, UI in `template_app`
4. **Docs are code** — `CURRENT_STATE.md` updates are mandatory

## Quick Start

### Prerequisites

- Flutter SDK (stable)
- [Melos](https://melos.invertase.dev/): `dart pub global activate melos`

### Clone and Initialize

```bash
git clone <your-template-repo-url> my-new-app
cd my-new-app

# Customize project name and packages (optional — defaults work as-is)
./tools/scripts/init_project.sh --name "My App" --slug my_app

melos bootstrap
melos run analyze
melos run test
```

### Run the App

```bash
cd packages/template_app
flutter run
```

### First AI Task

Open in Cursor, then use a Feature prompt from `.cursor/prompts/feature.md`:

```
Feature name: Settings screen
Layer: app
Reference: docs/features/settings/RFC.md
Scope: packages/template_app/lib/features/settings/
Do NOT: Core package changes; no persistence yet
Acceptance: Settings screen renders; widget test passes
Docs: CURRENT_STATE.md
```

For exploration, use the Research template from `.cursor/prompts/research.md`.

## Architecture

```mermaid
flowchart TB
  subgraph app [template_app - Flutter]
    UI[Widgets / Screens]
    Infra[Infrastructure]
  end
  subgraph core [template_core - Pure Dart]
    Domain[Domain Models]
    Rules[Business Rules]
  end
  UI --> Domain
  UI --> Rules
```

| Package | Role |
|---------|------|
| `template_core` | Pure Dart — domain logic, models, rules |
| `template_app` | Flutter — UI, navigation, infrastructure |

## What's Included

| Path | Purpose |
|------|---------|
| `AGENTS.md` | AI agent onboarding (read first) |
| `.cursor/rules/` | Auto-loaded Cursor rules (8 rules) |
| `.cursor/prompts/` | 8 typed prompt templates |
| `docs/ai/` | AI workflow, prompt guide, review checklist |
| `docs/workflow/` | DoD, doc update matrix, development loop |
| `docs/features/_template/` | Feature RFC template |
| `docs/state/CURRENT_STATE.md` | Living project state |
| `tools/scripts/init_project.sh` | Bootstrap customization |
| `tools/scripts/check_docs.sh` | Doc enforcement |
| `melos.yaml` | Monorepo scripts |

## Customization

Edit `template.config.yaml` or pass flags to `init_project.sh`:

```bash
./tools/scripts/init_project.sh \
  --name "My App" \
  --slug my_app \
  --core-package my_app_core \
  --app-package my_app \
  --description "My awesome Flutter app"
```

After init, fill in:

1. `docs/vision/PRODUCT_VISION.md`
2. `docs/ai/PROJECT_CONTEXT.md`
3. Your first RFC in `docs/features/`

## Commands

```bash
melos bootstrap           # Install all package dependencies
melos run test:core       # Fast — pure Dart, no Flutter
melos run test:app        # Flutter widget tests
melos run analyze         # Static analysis
melos run test            # Full test suite
```

## Relationship to ECHO

ECHO (Echo Puzzle) is the **reference implementation** that pioneered this workflow. When ECHO improves its agent setup, generic improvements are ported back to this template. Game-specific content (Echo mechanic, RFCs, design lore) stays in ECHO only.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for how to evolve this template.

## License

MIT — see [LICENSE](LICENSE).
