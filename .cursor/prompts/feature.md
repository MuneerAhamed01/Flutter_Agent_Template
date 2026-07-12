# Feature Implementation Prompt

Use this template when asking AI to implement a feature.

```
## Feature: [name]
Layer: [core | app | both]
Reference: docs/features/[name]/RFC.md

### Scope
- [files/areas to create or modify]

### Do NOT
- [explicit exclusions]

### Acceptance Criteria
- [ ] [testable criterion 1]
- [ ] [testable criterion 2]

### Tests
- Core: [describe]
- Widget: [describe]

### Docs to Update
- [ ] docs/state/CURRENT_STATE.md
- [ ] docs/features/[name]/RFC.md → Shipped
- [ ] docs/changelog/CHANGELOG.md (if user-visible)
```
