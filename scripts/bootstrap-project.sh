#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage:
  ./scripts/bootstrap-project.sh --name "Project Name" --type "dashboard" --description "Short description"
  ./scripts/bootstrap-project.sh "Project Name"

Options:
  --name          Project name
  --type          Project type, such as api, web app, dashboard, library, service
  --description   Short project description
  -h, --help      Show this help
EOF
}

PROJECT_NAME=""
PROJECT_TYPE=""
PROJECT_DESCRIPTION=""

while [ $# -gt 0 ]; do
  case "$1" in
    --name)
      PROJECT_NAME="${2:-}"
      shift 2
      ;;
    --type)
      PROJECT_TYPE="${2:-}"
      shift 2
      ;;
    --description)
      PROJECT_DESCRIPTION="${2:-}"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      if [ -z "$PROJECT_NAME" ]; then
        PROJECT_NAME="$1"
        shift
      else
        echo "Unknown argument: $1" >&2
        usage
        exit 1
      fi
      ;;
  esac
done

if [ -z "$PROJECT_NAME" ]; then
  read -r -p "Project name: " PROJECT_NAME
fi

if [ -z "$PROJECT_TYPE" ]; then
  read -r -p "Project type: " PROJECT_TYPE
fi

if [ -z "$PROJECT_DESCRIPTION" ]; then
  read -r -p "Short description: " PROJECT_DESCRIPTION
fi

if [ -z "$PROJECT_NAME" ] || [ -z "$PROJECT_TYPE" ] || [ -z "$PROJECT_DESCRIPTION" ]; then
  echo "Project name, type, and description are required." >&2
  exit 1
fi

python3 - "$PROJECT_NAME" "$PROJECT_TYPE" "$PROJECT_DESCRIPTION" <<'PY'
from pathlib import Path
import sys

name, project_type, description = sys.argv[1:4]

def replace_once(path, old, new):
    file_path = Path(path)
    text = file_path.read_text(encoding="utf-8")
    if old not in text:
        raise SystemExit(f"Expected placeholder not found in {path}: {old}")
    file_path.write_text(text.replace(old, new, 1), encoding="utf-8")

replace_once(".project/STATE.md", 'name: ""', f'name: "{name}"')
replace_once(".project/STATE.md", 'type: ""', f'type: "{project_type}"')
replace_once(".project/STATE.md", 'description: ""', f'description: "{description}"')

replace_once("PROJECT_RULES.md", "- Name: `<project name>`", f"- Name: {name}")
replace_once("PROJECT_RULES.md", "- Type: `<api | web app | mobile app | dashboard | library | service | other>`", f"- Type: {project_type}")
replace_once("PROJECT_RULES.md", "- Short description: `<one paragraph>`", f"- Short description: {description}")

replace_once("docs/PRODUCT.md", "- `<problem statement>`", f"- {description}")
PY

echo "Initialized Engineering OS for: $PROJECT_NAME"
echo "Next: fill PROJECT_RULES.md, then invoke /project with the initial idea"
