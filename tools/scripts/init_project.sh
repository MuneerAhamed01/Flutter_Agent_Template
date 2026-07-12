#!/usr/bin/env bash
# Customize the Flutter Agent Template for a new project.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
cd "$ROOT"

CONFIG_FILE="$ROOT/template.config.yaml"

usage() {
  cat <<'EOF'
Usage: init_project.sh [options]

Options:
  --name NAME           Human-readable project name (e.g. "My App")
  --slug SLUG           Project slug / melos name (e.g. my_app)
  --core-package NAME   Core package name (default: ${slug}_core)
  --app-package NAME    App package name (default: slug)
  --description TEXT    Project description
  --dry-run             Show changes without applying
  -h, --help            Show this help

Reads defaults from template.config.yaml when flags are omitted.
EOF
}

read_config() {
  local key="$1"
  local default="${2:-}"
  if [[ -f "$CONFIG_FILE" ]]; then
    local val
    val=$(grep -E "^${key}:" "$CONFIG_FILE" | head -1 | sed 's/^[^:]*:[[:space:]]*//' | sed 's/^"//' | sed 's/"$//')
    if [[ -n "$val" ]]; then
      echo "$val"
      return
    fi
  fi
  echo "$default"
}

PROJECT_NAME=""
PROJECT_SLUG=""
CORE_PACKAGE=""
APP_PACKAGE=""
PROJECT_DESCRIPTION=""
DRY_RUN=false

while [[ $# -gt 0 ]]; do
  case "$1" in
    --name) PROJECT_NAME="$2"; shift 2 ;;
    --slug) PROJECT_SLUG="$2"; shift 2 ;;
    --core-package) CORE_PACKAGE="$2"; shift 2 ;;
    --app-package) APP_PACKAGE="$2"; shift 2 ;;
    --description) PROJECT_DESCRIPTION="$2"; shift 2 ;;
    --dry-run) DRY_RUN=true; shift ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown option: $1"; usage; exit 1 ;;
  esac
done

OLD_CORE=$(read_config "core_package" "template_core")
OLD_APP=$(read_config "app_package" "template_app")
OLD_SLUG=$(read_config "melos_name" "template_project")
OLD_NAME=$(read_config "project_name" "Template Project")
OLD_DESC=$(read_config "project_description" "A Flutter monorepo with agent-driven development standards.")

PROJECT_NAME="${PROJECT_NAME:-$OLD_NAME}"
PROJECT_SLUG="${PROJECT_SLUG:-$OLD_SLUG}"
CORE_PACKAGE="${CORE_PACKAGE:-${PROJECT_SLUG}_core}"
APP_PACKAGE="${APP_PACKAGE:-$PROJECT_SLUG}"
PROJECT_DESCRIPTION="${PROJECT_DESCRIPTION:-$OLD_DESC}"
MELOS_NAME="$PROJECT_SLUG"
DART_SDK=$(read_config "dart_sdk" "^3.12.0")
STATE_DOC=$(read_config "state_doc" "docs/state/CURRENT_STATE.md")

echo "Initializing project:"
echo "  Name:        $PROJECT_NAME"
echo "  Slug:        $PROJECT_SLUG"
echo "  Core:        $OLD_CORE -> $CORE_PACKAGE"
echo "  App:         $OLD_APP -> $APP_PACKAGE"
echo "  Description: $PROJECT_DESCRIPTION"

run_sed() {
  local file="$1"
  shift
  if [[ "$(uname)" == "Darwin" ]]; then
    sed -i '' "$@" "$file"
  else
    sed -i "$@" "$file"
  fi
}

replace_in_dart_tree() {
  local dir="$1"
  [[ -d "$dir" ]] || return 0
  while IFS= read -r -d '' dart_file; do
    run_sed "$dart_file" \
      -e "s|package:${OLD_CORE}/${OLD_CORE}.dart|package:${CORE_PACKAGE}/${CORE_PACKAGE}.dart|g" \
      -e "s|package:${OLD_CORE}/|package:${CORE_PACKAGE}/|g" \
      -e "s|package:${OLD_APP}/|package:${APP_PACKAGE}/|g"
  done < <(find "$dir" -name '*.dart' -print0)
}

replace_in_file() {
  local file="$1"
  [[ -f "$file" ]] || return 0
  if [[ "$DRY_RUN" == true ]]; then
    echo "[dry-run] Would update: $file"
    return 0
  fi
  local sed_args=(
    -e "s/{{project_name}}/$PROJECT_NAME/g"
    -e "s/{{project_slug}}/$PROJECT_SLUG/g"
    -e "s/{{project_description}}/$PROJECT_DESCRIPTION/g"
    -e "s/{{core_package}}/$CORE_PACKAGE/g"
    -e "s/{{app_package}}/$APP_PACKAGE/g"
    -e "s/{{melos_name}}/$MELOS_NAME/g"
    -e "s/{{dart_sdk}}/$DART_SDK/g"
    -e "s|{{state_doc}}|$STATE_DOC|g"
    -e "s/$OLD_CORE/$CORE_PACKAGE/g"
    -e "s/$OLD_APP/$APP_PACKAGE/g"
    -e "s/$OLD_SLUG/$MELOS_NAME/g"
    -e "s/template_project_workspace/${MELOS_NAME}_workspace/g"
  )
  if [[ "$(uname)" == "Darwin" ]]; then
    sed -i '' "${sed_args[@]}" "$file"
  else
    sed -i "${sed_args[@]}" "$file"
  fi
}

if [[ "$DRY_RUN" != true ]]; then
  if [[ "$OLD_CORE" != "$CORE_PACKAGE" && -d "packages/$OLD_CORE" ]]; then
    mv "packages/$OLD_CORE" "packages/$CORE_PACKAGE"
  fi
  if [[ "$OLD_APP" != "$APP_PACKAGE" && -d "packages/$OLD_APP" ]]; then
    mv "packages/$OLD_APP" "packages/$APP_PACKAGE"
  fi

  if [[ -f "packages/$CORE_PACKAGE/lib/${OLD_CORE}.dart" ]]; then
    mv "packages/$CORE_PACKAGE/lib/${OLD_CORE}.dart" "packages/$CORE_PACKAGE/lib/${CORE_PACKAGE}.dart"
  fi

  if [[ -f "docs/folders/${OLD_CORE}.md" ]]; then
    mv "docs/folders/${OLD_CORE}.md" "docs/folders/${CORE_PACKAGE}.md"
  fi
  if [[ -f "docs/folders/${OLD_APP}.md" ]]; then
    mv "docs/folders/${OLD_APP}.md" "docs/folders/${APP_PACKAGE}.md"
  fi
fi

# Update template.config.yaml
if [[ "$DRY_RUN" != true ]]; then
  cat > "$CONFIG_FILE" <<EOF
project_name: "$PROJECT_NAME"
project_slug: "$PROJECT_SLUG"
project_description: "$PROJECT_DESCRIPTION"
core_package: "$CORE_PACKAGE"
app_package: "$APP_PACKAGE"
melos_name: "$MELOS_NAME"
dart_sdk: "$DART_SDK"
state_doc: "$STATE_DOC"

layers:
  - core
  - app
  - docs
EOF
fi

# Files to process
FILES=(
  AGENTS.md
  melos.yaml
  pubspec.yaml
  template.config.yaml
  .cursor/rules/00-project.mdc
  .cursor/rules/10-core.mdc
  .cursor/rules/20-app.mdc
  .cursor/rules/30-docs.mdc
  .cursor/rules/40-testing.mdc
  .cursor/rules/50-review.mdc
  .cursor/rules/60-prompting.mdc
  docs/00-START-HERE.md
  docs/GETTING_STARTED.md
  docs/ai/PROJECT_CONTEXT.md
  docs/ai/AI_COLLABORATION.md
  docs/ai/AI_PROMPT_GUIDE.md
  docs/ai/AI_REVIEW_CHECKLIST.md
  docs/ai/AI_WORKFLOW.md
  docs/workflow/DEFINITION_OF_DONE.md
  docs/workflow/DOC_UPDATE_MATRIX.md
  docs/workflow/DOC_AUTOMATION.md
  docs/workflow/DEVELOPMENT.md
  docs/state/CURRENT_STATE.md
  docs/architecture/OVERVIEW.md
  docs/architecture/FOLDER_STRUCTURE.md
  docs/decisions/0001-template-monorepo.md
  docs/folders/README.md
  "docs/folders/${CORE_PACKAGE}.md"
  "docs/folders/${APP_PACKAGE}.md"
  packages/"$CORE_PACKAGE"/pubspec.yaml
  packages/"$CORE_PACKAGE"/README.md
  packages/"$CORE_PACKAGE"/lib/"${CORE_PACKAGE}".dart
  packages/"$APP_PACKAGE"/pubspec.yaml
  packages/"$APP_PACKAGE"/README.md
)

while IFS= read -r -d '' file; do
  FILES+=("$file")
done < <(find docs .cursor -type f \( -name '*.md' -o -name '*.mdc' \) -print0 2>/dev/null || true)

for file in "${FILES[@]}"; do
  replace_in_file "$file"
done

if [[ "$DRY_RUN" != true ]]; then
  # Update pubspec path and dependency keys
  if [[ -f "packages/$APP_PACKAGE/pubspec.yaml" ]]; then
    run_sed "packages/$APP_PACKAGE/pubspec.yaml" \
      -e "s|path: ../$OLD_CORE|path: ../$CORE_PACKAGE|g" \
      -e "s/^  ${OLD_CORE}:$/  ${CORE_PACKAGE}:/g"
    run_sed "packages/$CORE_PACKAGE/pubspec.yaml" \
      -e "s/^name: ${OLD_CORE}$/name: ${CORE_PACKAGE}/g"
    run_sed "packages/$APP_PACKAGE/pubspec.yaml" \
      -e "s/^name: ${OLD_APP}$/name: ${APP_PACKAGE}/g"
  fi

  replace_in_dart_tree "packages/$APP_PACKAGE/lib"
  replace_in_dart_tree "packages/$APP_PACKAGE/test"
  replace_in_dart_tree "packages/$CORE_PACKAGE/test"
  replace_in_dart_tree "packages/$CORE_PACKAGE/lib"

  echo ""
  echo "Running melos bootstrap..."
  if command -v melos &>/dev/null; then
    melos bootstrap
    echo ""
    echo "Done! Next steps:"
    echo "  1. Fill docs/vision/PRODUCT_VISION.md"
    echo "  2. Update docs/ai/PROJECT_CONTEXT.md"
    echo "  3. Run: melos run analyze && melos run test"
    echo "  4. Create your first RFC from docs/features/_template/RFC.md"
  else
    echo "Melos not found. Install: dart pub global activate melos"
    echo "Then run: melos bootstrap && melos run analyze && melos run test"
  fi
else
  echo "[dry-run] Complete. No files modified."
fi
