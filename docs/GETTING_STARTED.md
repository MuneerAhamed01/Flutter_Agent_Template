# Getting Started

## Prerequisites

- Flutter SDK (stable channel)
- Dart SDK (bundled with Flutter)
- [Melos](https://melos.invertase.dev/): `dart pub global activate melos`

## Setup

```bash
git clone <your-repo-url> my-app
cd my-app

# Customize project name and package names (optional if using defaults)
./tools/scripts/init_project.sh --name "My App" --slug my_app

melos bootstrap
melos run analyze
melos run test
```

## Run the App

```bash
cd packages/template_app
flutter run
```

## Using Cursor AI

1. Open the repo in Cursor — rules in `.cursor/rules/` load automatically
2. Read [AGENTS.md](../AGENTS.md) and [ai/AI_WORKFLOW.md](ai/AI_WORKFLOW.md)
3. For any task, use a prompt template from `.cursor/prompts/`
4. Include all required fields (Scope, Layer, Reference, Do NOT, Acceptance, Docs)

### Example Feature Prompt

```
Feature name: Home screen greeting
Layer: app
Reference: docs/features/home-greeting/RFC.md
Scope: packages/template_app/lib/features/home/
Do NOT: Add navigation; no core package changes
Acceptance: Widget test passes; greeting shows app name from core
Docs: CURRENT_STATE.md
```

## Next Steps

1. Fill in [vision/PRODUCT_VISION.md](vision/PRODUCT_VISION.md)
2. Update [ai/PROJECT_CONTEXT.md](ai/PROJECT_CONTEXT.md)
3. Create your first RFC from [features/_template/RFC.md](features/_template/RFC.md)
