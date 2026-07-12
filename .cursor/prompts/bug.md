# Bug Fix Prompt

```
## Bug: [short description]
Layer: [core | app]

### Reproduction
1. [step 1]
2. [step 2]

### Expected
[what should happen]

### Actual
[what happens]

### Scope
- [files likely involved]

### Do NOT
- Refactor unrelated code
- Change architecture without ADR

### Tests
- [ ] Add regression test that fails before fix

### Docs
- [ ] docs/known-issues/ (remove if fixed)
- [ ] docs/changelog/CHANGELOG.md (if shipped)
- [ ] docs/state/CURRENT_STATE.md
```
