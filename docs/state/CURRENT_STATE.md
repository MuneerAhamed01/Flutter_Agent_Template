# Current State

> **Update this file after every meaningful change.**

Last updated: [description]

## Phase

**Foundation** — template initialized

## What Exists

### Monorepo
- [x] Melos workspace with `template_core` and `template_app`
- [x] Agent rules in `.cursor/rules/`
- [x] Prompt templates in `.cursor/prompts/`

### template_core
- [x] Pure Dart package skeleton
- [x] `Greeting` domain type with unit test

### template_app
- [x] Flutter app skeleton
- [x] Home screen rendering core greeting
- [x] Widget smoke test

## What Does NOT Exist Yet

- [ ] Product features beyond skeleton
- [ ] Navigation
- [ ] Persistence
- [ ] State management library chosen

## Dependencies

| Package | Version | Purpose |
|---------|---------|---------|
| melos | ^6.3.0 | Monorepo tooling |

## How to Run

```bash
melos bootstrap
melos run test
cd packages/template_app && flutter run
```

## Next Up

1. Fill `docs/vision/PRODUCT_VISION.md`
2. Choose state management and navigation
3. Create first feature RFC
