#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage:
  bash scripts/update-state.sh [options]

Options:
  --phase PHASE                 Set current_phase and target phase for status/gate updates
  --status STATUS               Set status for --phase
  --current-ticket VALUE        Set current_ticket, or null
  --blocker TEXT                Append a blocker entry
  --gate-result RESULT          Set last_quality_gate.result
  --gate-notes TEXT             Set last_quality_gate.notes
  --timestamp VALUE             Use explicit timestamp; defaults to current UTC time
  -h, --help                    Show this help

Allowed phases: DISCOVERY SPECIFICATION ARCHITECTURE DESIGN PLANNING IMPLEMENTATION VALIDATION RELEASE
Allowed statuses: NOT_STARTED IN_PROGRESS BLOCKED COMPLETED SKIPPED
Allowed gate results: PASS FAIL PASS_WITH_RISKS NOT_APPLICABLE
EOF
}

PHASE=""
STATUS=""
CURRENT_TICKET=""
BLOCKER=""
GATE_RESULT=""
GATE_NOTES=""
TIMESTAMP=""

while [ $# -gt 0 ]; do
  case "$1" in
    --phase)
      PHASE="${2:-}"
      shift 2
      ;;
    --status)
      STATUS="${2:-}"
      shift 2
      ;;
    --current-ticket)
      CURRENT_TICKET="${2:-}"
      shift 2
      ;;
    --blocker)
      BLOCKER="${2:-}"
      shift 2
      ;;
    --gate-result)
      GATE_RESULT="${2:-}"
      shift 2
      ;;
    --gate-notes)
      GATE_NOTES="${2:-}"
      shift 2
      ;;
    --timestamp)
      TIMESTAMP="${2:-}"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown argument: $1" >&2
      usage
      exit 1
      ;;
  esac
done

python3 - "$PHASE" "$STATUS" "$CURRENT_TICKET" "$BLOCKER" "$GATE_RESULT" "$GATE_NOTES" "$TIMESTAMP" <<'PY'
from __future__ import annotations

from datetime import datetime, timezone
from pathlib import Path
import re
import sys

phase, status, current_ticket, blocker, gate_result, gate_notes, timestamp = sys.argv[1:8]

allowed_phases = {
    "DISCOVERY",
    "SPECIFICATION",
    "ARCHITECTURE",
    "DESIGN",
    "PLANNING",
    "IMPLEMENTATION",
    "VALIDATION",
    "RELEASE",
}
allowed_statuses = {"NOT_STARTED", "IN_PROGRESS", "BLOCKED", "COMPLETED", "SKIPPED"}
allowed_gate_results = {"PASS", "FAIL", "PASS_WITH_RISKS", "NOT_APPLICABLE"}

if phase and phase not in allowed_phases:
    raise SystemExit(f"Invalid phase: {phase}")
if status and status not in allowed_statuses:
    raise SystemExit(f"Invalid status: {status}")
if status and not phase:
    raise SystemExit("--status requires --phase")
if gate_result and gate_result not in allowed_gate_results:
    raise SystemExit(f"Invalid gate result: {gate_result}")
if (gate_result or gate_notes) and not phase:
    raise SystemExit("--gate-result/--gate-notes require --phase")

stamp = timestamp or datetime.now(timezone.utc).replace(microsecond=0).isoformat().replace("+00:00", "Z")

path = Path(".project/STATE.md")
text = path.read_text(encoding="utf-8")
match = re.search(r"```yaml\n(.*?)\n```", text, re.S)
if not match:
    raise SystemExit("STATE.md must contain one yaml fenced block")

yaml_block = match.group(1)

def yaml_quote(value: str) -> str:
    if value == "null":
        return "null"
    escaped = value.replace("\\", "\\\\").replace('"', '\\"')
    return f'"{escaped}"'

def replace_line(block: str, key: str, value: str) -> str:
    pattern = re.compile(rf"^({re.escape(key)}:\s*).*$", re.M)
    if not pattern.search(block):
        raise SystemExit(f"Missing key in STATE.md: {key}")
    return pattern.sub(rf"\1{value}", block, count=1)

if phase:
    yaml_block = replace_line(yaml_block, "current_phase", phase)

if current_ticket:
    yaml_block = replace_line(yaml_block, "current_ticket", yaml_quote(current_ticket))

if status:
    phase_pattern = re.compile(rf"(^  {phase}:\n(?:    .*\n)*?    status:\s*).*$", re.M)
    if not phase_pattern.search(yaml_block):
        raise SystemExit(f"Missing phase status in STATE.md: {phase}")
    yaml_block = phase_pattern.sub(rf"\1{status}", yaml_block, count=1)

if blocker:
    marker = "blockers: []"
    entry = f'blockers:\n  - {yaml_quote(blocker)}'
    if marker in yaml_block:
        yaml_block = yaml_block.replace(marker, entry, 1)
    else:
        block_pattern = re.compile(r"^(blockers:\n(?:  - .*\n)*)", re.M)
        if not block_pattern.search(yaml_block):
            raise SystemExit("Missing blockers section in STATE.md")
        yaml_block = block_pattern.sub(lambda m: m.group(1) + f"  - {yaml_quote(blocker)}\n", yaml_block, count=1)

if gate_result or gate_notes:
    yaml_block = re.sub(r"^(  phase:\s*).*$", rf"\1{phase}", yaml_block, count=1, flags=re.M)
    yaml_block = re.sub(r"^(  result:\s*).*$", rf"\1{gate_result or 'null'}", yaml_block, count=1, flags=re.M)
    yaml_block = re.sub(r"^(  checked_at:\s*).*$", rf"\1{yaml_quote(stamp)}", yaml_block, count=1, flags=re.M)
    yaml_block = re.sub(r"^(  notes:\s*).*$", rf"\1{yaml_quote(gate_notes or 'null')}", yaml_block, count=1, flags=re.M)

yaml_block = replace_line(yaml_block, "last_updated", yaml_quote(stamp))

in_progress = re.findall(r"^    status:\s*IN_PROGRESS$", yaml_block, re.M)
if len(in_progress) > 1:
    raise SystemExit("Refusing to write STATE.md with more than one IN_PROGRESS phase")

new_text = text[: match.start(1)] + yaml_block + text[match.end(1) :]
path.write_text(new_text, encoding="utf-8")
PY

echo "Updated .project/STATE.md"
