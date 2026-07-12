#!/usr/bin/env bash
# Validates the template by initializing in a temp directory and running tests.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
TEMP_DIR=$(mktemp -d)
trap 'rm -rf "$TEMP_DIR"' EXIT

echo "Copying template to $TEMP_DIR..."
rsync -a --exclude '.git' --exclude '.dart_tool' --exclude 'build' --exclude '.melos_tool' "$ROOT/" "$TEMP_DIR/"

cd "$TEMP_DIR"
chmod +x tools/scripts/init_project.sh

echo "Running init_project.sh..."
./tools/scripts/init_project.sh \
  --name "Validate App" \
  --slug validate_app \
  --core-package validate_core \
  --app-package validate_app

echo "Running melos bootstrap..."
dart pub global activate melos
export PATH="$PATH:$HOME/.pub-cache/bin"
melos bootstrap

echo "Running analyze..."
melos run analyze

echo "Running tests..."
melos run test

echo "Checking for leaked ECHO references..."
LEAK_PATHS=(packages docs .cursor tools/scripts/check_docs.sh tools/scripts/init_project.sh)
if rg -i 'echo_engine|echo_app|crystal echo' "${LEAK_PATHS[@]}" -q 2>/dev/null; then
  echo "ERROR: Found ECHO-specific references in template code/docs."
  rg -i 'echo_engine|echo_app|crystal echo' "${LEAK_PATHS[@]}"
  exit 1
fi

echo "Template validation passed."
