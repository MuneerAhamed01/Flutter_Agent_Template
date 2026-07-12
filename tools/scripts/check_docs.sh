#!/usr/bin/env bash
# Validates that CURRENT_STATE.md was updated when code changes.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
cd "$ROOT"

STATE_DOC="${STATE_DOC:-docs/state/CURRENT_STATE.md}"

if ! git rev-parse --is-inside-work-tree &>/dev/null; then
  echo "Not a git repo — skipping doc check."
  exit 0
fi

CHANGED=$(git diff --name-only HEAD 2>/dev/null || true)
STAGED=$(git diff --cached --name-only 2>/dev/null || true)
ALL_CHANGES="$CHANGED $STAGED"

CODE_CHANGED=false
for pattern in "packages/" "lib/"; do
  if echo "$ALL_CHANGES" | grep -q "$pattern"; then
    CODE_CHANGED=true
    break
  fi
done

if [ "$CODE_CHANGED" = true ]; then
  if ! echo "$ALL_CHANGES" | grep -q "$STATE_DOC"; then
    echo "WARNING: Code changed but $STATE_DOC was not updated."
    echo "See docs/workflow/DOC_UPDATE_MATRIX.md"
    exit 1
  fi
fi

echo "Doc check passed."
