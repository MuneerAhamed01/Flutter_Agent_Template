# ADR-0001: Melos Monorepo with Core/App Split

Date: 2026-01-01
Status: Accepted

## Context

We need a Flutter project structure that:
- Keeps domain logic testable without Flutter
- Separates UI from business rules
- Supports AI-assisted development with clear layer boundaries

## Decision

Use a Melos monorepo with two packages:

- `template_core` — pure Dart, all domain logic
- `template_app` — Flutter UI shell

## Consequences

### Positive
- Fast unit tests for core logic (`dart test`, no Flutter)
- Clear layer rules for AI agents
- Core package can be reused (CLI, server, tests)

### Negative
- More setup than a single-package Flutter app
- Requires melos bootstrap on clone

## Alternatives Considered

1. **Single Flutter package** — rejected because domain logic would mix with UI
2. **Separate repos** — rejected because coordinated changes are harder for solo/small teams
