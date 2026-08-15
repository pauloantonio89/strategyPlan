#!/usr/bin/env bash
set -euo pipefail

echo "Engineering OS validation"

failures=0

require_file() {
  local file="$1"
  if [ ! -f "$file" ]; then
    echo "Missing required file: $file" >&2
    failures=$((failures + 1))
  fi
}

require_dir() {
  local dir="$1"
  if [ ! -d "$dir" ]; then
    echo "Missing required directory: $dir" >&2
    failures=$((failures + 1))
  fi
}

run_if_present() {
  local cmd="$1"
  command -v "$cmd" >/dev/null 2>&1
}

required_files=(
  "AGENTS.md"
  "README.md"
  "PROJECT_RULES.md"
  ".project/STATE.md"
  ".agents/EXTERNAL_SKILLS.md"
  ".agents/skills/core/project/SKILL.md"
  "docs/CONTEXT.md"
  "docs/PRODUCT.md"
  "docs/DOMAIN.md"
  "docs/SPEC.md"
  "docs/ARCHITECTURE.md"
  "docs/DESIGN.md"
  "docs/SKILL_RESOLUTION.md"
  "docs/QUALITY_GATE_EXECUTION.md"
  "docs/DECISIONS.md"
  "docs/HANDOFF.md"
  "docs/adr/ADR-TEMPLATE.md"
  "docs/specs/TICKET-TEMPLATE.md"
  "docs/releases/RELEASE-TEMPLATE.md"
  "docs/ENGINEERING_OS_EVOLUTION.md"
  "docs/IMPLEMENTATION_REPORT_V2.md"
  "quality/DEFINITION_OF_READY.md"
  "quality/DEFINITION_OF_DONE.md"
  "quality/CODE_REVIEW_CHECKLIST.md"
  "quality/ARCHITECTURE_CHECKLIST.md"
  "quality/SECURITY_CHECKLIST.md"
  "quality/PRODUCTION_CHECKLIST.md"
  "scripts/update-state.sh"
  ".agents/skills/product/brainstorming/SKILL.md"
  ".agents/skills/product/product-discovery/SKILL.md"
  ".agents/skills/product/prd-analysis/SKILL.md"
  ".agents/skills/product/requirements-review/SKILL.md"
  ".agents/skills/product/acceptance-criteria/SKILL.md"
  ".agents/skills/architecture/system-design/SKILL.md"
  ".agents/skills/architecture/api-design/SKILL.md"
  ".agents/skills/architecture/database-design/SKILL.md"
  ".agents/skills/architecture/integration-design/SKILL.md"
  ".agents/skills/architecture/architecture-review/SKILL.md"
  ".agents/skills/architecture/security-review/SKILL.md"
  ".agents/skills/architecture/performance-review/SKILL.md"
  ".agents/skills/design/ux-discovery/SKILL.md"
  ".agents/skills/design/information-architecture/SKILL.md"
  ".agents/skills/design/ui-design/SKILL.md"
  ".agents/skills/design/design-system/SKILL.md"
  ".agents/skills/design/accessibility-review/SKILL.md"
  ".agents/skills/design/visual-qa/SKILL.md"
  ".agents/skills/delivery/release-readiness/SKILL.md"
  ".agents/skills/delivery/production-readiness/SKILL.md"
  ".agents/skills/delivery/observability-review/SKILL.md"
  ".agents/skills/delivery/post-release-review/SKILL.md"
  "docs/examples/internal-support-ticket-dashboard/README.md"
  "docs/examples/internal-support-ticket-dashboard/CONTEXT.md"
  "docs/examples/internal-support-ticket-dashboard/PRODUCT.md"
  "docs/examples/internal-support-ticket-dashboard/DOMAIN.md"
  "docs/examples/internal-support-ticket-dashboard/SPEC.md"
  "docs/examples/internal-support-ticket-dashboard/ARCHITECTURE.md"
  "docs/examples/internal-support-ticket-dashboard/DESIGN.md"
  "docs/examples/internal-support-ticket-dashboard/TICKETS.md"
  "docs/examples/internal-support-ticket-dashboard/STATE-TRANSITIONS.md"
  "docs/examples/internal-support-ticket-dashboard/ORCHESTRATOR-TESTS.md"
)

required_dirs=(
  ".agents/workflows"
  ".agents/roles"
  ".agents/skills/core"
  ".agents/skills/product"
  ".agents/skills/architecture"
  ".agents/skills/design"
  ".agents/skills/delivery"
  "docs/adr"
  "docs/specs"
  "docs/releases"
  "docs/examples"
  "quality"
  "scripts"
)

for file in "${required_files[@]}"; do
  require_file "$file"
done

for dir in "${required_dirs[@]}"; do
  require_dir "$dir"
done

workflow_count="$(find .agents/workflows -maxdepth 1 -type f -name '*.md' | wc -l | tr -d ' ')"
if [ "$workflow_count" != "8" ]; then
  echo "Expected 8 workflow files, found $workflow_count" >&2
  failures=$((failures + 1))
fi

skill_count="$(find .agents/skills -mindepth 3 -maxdepth 3 -type f -name 'SKILL.md' | wc -l | tr -d ' ')"
if [ "$skill_count" -lt 22 ]; then
  echo "Expected at least 22 internal skills, found $skill_count" >&2
  failures=$((failures + 1))
fi

for referenced_workflow in \
  ".agents/workflows/01-discovery.md" \
  ".agents/workflows/02-specification.md" \
  ".agents/workflows/03-architecture.md" \
  ".agents/workflows/04-design.md" \
  ".agents/workflows/05-planning.md" \
  ".agents/workflows/06-implementation.md" \
  ".agents/workflows/07-validation.md" \
  ".agents/workflows/08-release.md"; do
  require_file "$referenced_workflow"
done

if ! grep -q "STATE -> WORKFLOW -> SKILLS -> ARTIFACTS -> QUALITY GATE -> STATE TRANSITION" ".agents/skills/core/project/SKILL.md"; then
  echo "/project skill does not document the orchestration loop" >&2
  failures=$((failures + 1))
fi

if ! grep -q "PASS_WITH_RISKS" "docs/QUALITY_GATE_EXECUTION.md"; then
  echo "Quality gate execution model must include PASS_WITH_RISKS" >&2
  failures=$((failures + 1))
fi

if run_if_present python3; then
  python3 - <<'PY' || failures=$((failures + 1))
from pathlib import Path
import re

state = Path(".project/STATE.md").read_text(encoding="utf-8")
match = re.search(r"```yaml\n(.*?)\n```", state, re.S)
if not match:
    raise SystemExit("STATE.md must contain a yaml fenced block")

try:
    import yaml  # type: ignore
except Exception:
    raise SystemExit(0)

data = yaml.safe_load(match.group(1))
allowed = {"NOT_STARTED", "IN_PROGRESS", "BLOCKED", "COMPLETED", "SKIPPED"}
allowed_phases = {"DISCOVERY", "SPECIFICATION", "ARCHITECTURE", "DESIGN", "PLANNING", "IMPLEMENTATION", "VALIDATION", "RELEASE"}
if data.get("current_phase") not in allowed_phases:
    raise SystemExit(f"Invalid current_phase: {data.get('current_phase')}")
for phase, details in data.get("phases", {}).items():
    if phase not in allowed_phases:
        raise SystemExit(f"Invalid phase: {phase}")
    status = details.get("status")
    if status not in allowed:
        raise SystemExit(f"Invalid status for {phase}: {status}")
    if status == "SKIPPED" and not details.get("skipped_reason"):
        raise SystemExit(f"{phase} is SKIPPED without skipped_reason")
gate = data.get("last_quality_gate") or {}
result = gate.get("result")
if result not in {None, "PASS", "FAIL", "PASS_WITH_RISKS", "NOT_APPLICABLE"}:
    raise SystemExit(f"Invalid last_quality_gate.result: {result}")
PY
fi

actions=()

if [ -f package.json ] && run_if_present npm && run_if_present node; then
  for script in lint typecheck test build; do
    if node -e "const p=require('./package.json'); process.exit(p.scripts && p.scripts['$script'] ? 0 : 1)" 2>/dev/null; then
      actions+=("npm run $script")
    fi
  done
fi

for action in "${actions[@]}"; do
  echo "> $action"
  eval "$action"
done

if [ "$failures" -gt 0 ]; then
  echo "Engineering OS validation failed with $failures issue(s)." >&2
  exit 1
fi

echo "Engineering OS validation passed."
