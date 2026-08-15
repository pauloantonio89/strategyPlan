---
name: project
description: User-invoked orchestrator for Senior Engineering OS. Resolves current phase from STATE, selects the workflow and relevant skills, checks gates, and updates STATE when evidence supports a transition.
disable-model-invocation: true
---

# Project

## Purpose

Orchestrate the Engineering OS loop:

```text
STATE -> WORKFLOW -> SKILLS -> ARTIFACTS -> QUALITY GATE -> STATE TRANSITION
```

This skill routes work. It does not replace workflows, copy skill procedures, or execute every activity itself.

## When to use

- The user invokes `/project`.
- The user says `/project continue`.
- The user asks to implement, validate, release, or move the current project forward.
- The agent needs to resume from `.project/STATE.md` instead of restarting context from memory.

## Inputs

- User request or continuation instruction.
- `AGENTS.md`
- `PROJECT_RULES.md`
- `.project/STATE.md`
- Workflow matching `current_phase`.
- Relevant canonical docs for the phase.
- `.agents/EXTERNAL_SKILLS.md`
- `docs/SKILL_RESOLUTION.md`
- `docs/QUALITY_GATE_EXECUTION.md`

## Procedure

1. Read `AGENTS.md`, `PROJECT_RULES.md`, and `.project/STATE.md`.
2. Identify `current_phase`, phase status, `current_ticket`, blockers, known risks, open decisions, and last quality gate.
3. If the phase is `BLOCKED`, explain the blocker and work only on resolving or clarifying it.
4. Load only the workflow for `current_phase`.
5. Load the canonical artifacts required by that workflow.
6. Estimate complexity (`LOW`, `MEDIUM`, `HIGH`) and risk (`LOW`, `MEDIUM`, `HIGH`, `CRITICAL`) using contextual judgment.
7. Select skills using `docs/SKILL_RESOLUTION.md`; do not load all skills.
8. Execute or delegate the next appropriate activity.
9. Produce or update only the artifacts required by the phase and request.
10. Evaluate the phase quality gate using `docs/QUALITY_GATE_EXECUTION.md`.
11. Update `.project/STATE.md` only when evidence supports the transition. Prefer `scripts/update-state.sh` for simple state edits.
12. Report what changed, gate result, blockers, and next phase/action.

## Phase routing

| Phase | Workflow | Primary skills |
|---|---|---|
| `DISCOVERY` | `.agents/workflows/01-discovery.md` | `product/brainstorming`, `product/product-discovery`, upstream `grill-with-docs`, upstream `domain-modeling`, upstream `research` |
| `SPECIFICATION` | `.agents/workflows/02-specification.md` | upstream `to-spec`, `product/prd-analysis`, `product/requirements-review`, `product/acceptance-criteria` |
| `ARCHITECTURE` | `.agents/workflows/03-architecture.md` | `architecture/system-design`, upstream `codebase-design`, `architecture/api-design`, `architecture/database-design`, `architecture/integration-design`, `architecture/security-review`, `architecture/architecture-review` |
| `DESIGN` | `.agents/workflows/04-design.md` | `design/ux-discovery`, `design/information-architecture`, `design/ui-design`, `design/design-system`, `design/accessibility-review` |
| `PLANNING` | `.agents/workflows/05-planning.md` | upstream `to-tickets`, `product/acceptance-criteria` |
| `IMPLEMENTATION` | `.agents/workflows/06-implementation.md` | upstream `implement`, upstream `tdd`, upstream `codebase-design`, upstream `diagnosing-bugs` when needed |
| `VALIDATION` | `.agents/workflows/07-validation.md` | upstream `code-review`, `architecture/architecture-review`, `architecture/security-review`, `design/visual-qa` when applicable |
| `RELEASE` | `.agents/workflows/08-release.md` | `delivery/release-readiness`, `delivery/production-readiness`, `delivery/observability-review`, upstream `handoff` when context transfer is needed |

## Risk and complexity

Use simple judgment, not scoring.

- `LOW`: small content change, simple landing page, low-risk internal workflow.
- `MEDIUM`: internal CRUD/dashboard, moderate integration, shared module change.
- `HIGH`: public auth, personal data, tenant boundaries, external callbacks, migrations, financial or operationally critical workflows.
- `CRITICAL`: payments, irreversible data loss risk, privileged access, regulated or safety-critical domain.

Increase depth of architecture review, security review, tests, ADRs, observability, and release validation as risk rises.

## State transition rules

- Never mark a phase `COMPLETED` just because a document exists.
- `COMPLETED` means the phase quality gate passed.
- `BLOCKED` requires blocker, impact, needed decision, and owner when known.
- `SKIPPED` requires a reason.
- A `PASS_WITH_RISKS` gate can advance only when the risk is recorded in `.project/STATE.md`.
- A `FAIL` gate must keep or set the phase to `BLOCKED`.

## Output

- Selected phase, workflow, skills, and artifacts.
- Work performed or delegated.
- Gate result: `PASS`, `FAIL`, `PASS_WITH_RISKS`, or `NOT_APPLICABLE`.
- State update summary or reason no state update was made.
- Next recommended action.

## Quality criteria

- Honors `STATE` and `PROJECT_RULES`.
- Does not invent requirements.
- Loads only relevant workflow and skills.
- Keeps artifacts canonical and traceable.
- Records blockers and gate results honestly.
- Advances phases only with evidence.

## Do not

- Implement everything inside `/project`.
- Duplicate the content of other skills.
- Load all skills in every phase.
- Advance phase without a gate.
- Reopen settled decisions without evidence.
- Ignore `STATE` or `PROJECT_RULES`.
- Treat a checklist as automatic proof.
- Create documentation without a consumer.
- Make important architecture decisions silently.
