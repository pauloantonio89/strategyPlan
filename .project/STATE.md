# Project State

This file is the human- and agent-readable state machine for a project derived from Senior Engineering OS. Keep it current when a phase starts, completes, becomes blocked, or is intentionally skipped.

```yaml
project:
  name: ""
  type: ""
  description: ""

current_phase: DISCOVERY
current_ticket: null

phases:
  DISCOVERY:
    status: IN_PROGRESS
    artifacts:
      - docs/CONTEXT.md
      - docs/PRODUCT.md
      - docs/DOMAIN.md
    gate: ".agents/workflows/01-discovery.md"
    skipped_reason: null
  SPECIFICATION:
    status: NOT_STARTED
    artifacts:
      - docs/SPEC.md
    gate: ".agents/workflows/02-specification.md"
    skipped_reason: null
  ARCHITECTURE:
    status: NOT_STARTED
    artifacts:
      - docs/ARCHITECTURE.md
      - docs/adr/
    gate: ".agents/workflows/03-architecture.md"
    skipped_reason: null
  DESIGN:
    status: NOT_STARTED
    artifacts:
      - docs/DESIGN.md
    gate: ".agents/workflows/04-design.md"
    skipped_reason: null
  PLANNING:
    status: NOT_STARTED
    artifacts:
      - docs/specs/
    gate: ".agents/workflows/05-planning.md"
    skipped_reason: null
  IMPLEMENTATION:
    status: NOT_STARTED
    artifacts: []
    gate: "quality/DEFINITION_OF_READY.md"
    skipped_reason: null
  VALIDATION:
    status: NOT_STARTED
    artifacts:
      - quality/DEFINITION_OF_DONE.md
    gate: ".agents/workflows/07-validation.md"
    skipped_reason: null
  RELEASE:
    status: NOT_STARTED
    artifacts:
      - docs/releases/
    gate: "quality/PRODUCTION_CHECKLIST.md"
    skipped_reason: null

available_artifacts: []
open_decisions: []
known_risks: []
blockers: []
last_quality_gate:
  phase: null
  result: null
  checked_at: null
  notes: null
last_updated: null
```

## Allowed Statuses

- `NOT_STARTED`
- `IN_PROGRESS`
- `BLOCKED`
- `COMPLETED`
- `SKIPPED`

`SKIPPED` requires a `skipped_reason`. Use it only when the phase is not relevant to the project or change. Example: UI design can be skipped for a non-visual batch job, but API usability and operational interaction design may still be required.

## Transition Rules

- Only one phase should be `IN_PROGRESS` at a time.
- A phase becomes `COMPLETED` only when its workflow exit criteria and quality gate pass.
- A phase becomes `BLOCKED` when open questions, missing decisions, missing dependencies, or failed gates prevent progress.
- A later phase may start early only for low-risk discovery spikes; record the reason in `open_decisions` or `known_risks`.
- `SPECIFICATION` must not be `COMPLETED` if implementation-blocking open questions remain.
- `IMPLEMENTATION` must not start unless there are sufficient acceptance criteria and the Definition of Ready passes.
- `RELEASE` must not be `COMPLETED` if production readiness fails.
- Any phase can use lighter artifacts when risk is low, but the decision must still be explicit.

## Update Rules

- Update `current_phase` when a phase starts.
- Update `current_ticket` when implementation or validation focuses on one ticket.
- Add blockers as concrete statements with owner or next action when known.
- Record material risks even if accepted.
- Record the last executed quality gate with its result.

## Gate Results

- `PASS`
- `FAIL`
- `PASS_WITH_RISKS`
- `NOT_APPLICABLE`

## Blocker Format

Record blockers as concrete statements:

```yaml
blockers:
  - "SPECIFICATION: Acceptance criteria for overdue tickets are missing. Impact: cannot plan tickets. Decision needed: define overdue rule. Owner: product."
```

## Operational Decisions

Use `docs/DECISIONS.md` for process or product decisions that reduce ambiguity but do not deserve an ADR. Keep ADRs for hard-to-reverse architectural decisions.
