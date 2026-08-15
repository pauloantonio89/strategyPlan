# Quality Gate Execution

Quality gates combine checklist evidence, artifact review, and agent judgment. Not every gate can or should be automated, but every gate result must be recorded.

## Results

- `PASS`: required evidence is present and no blocker remains.
- `FAIL`: required evidence is missing or a blocker prevents progress.
- `PASS_WITH_RISKS`: progress is acceptable but risks are recorded.
- `NOT_APPLICABLE`: the gate does not apply and the reason is recorded.

## State Recording

Record gate results in `.project/STATE.md`:

```yaml
last_quality_gate:
  phase: SPECIFICATION
  result: PASS
  checked_at: "YYYY-MM-DDTHH:MM:SSZ"
  notes: "Acceptance criteria cover the initial dashboard scope."
```

## Phase Gates

| Phase | Gate | Evidence expected | Required conditions | Contextual conditions |
|---|---|---|---|---|
| `DISCOVERY` | Discovery exit criteria | `docs/CONTEXT.md`, `docs/PRODUCT.md`, `docs/DOMAIN.md` | Problem, users, outcomes, non-goals, constraints, core vocabulary, blockers recorded | Research notes when unknowns affect direction |
| `SPECIFICATION` | Specification exit criteria | `docs/SPEC.md` | Implementable requirements, acceptance criteria, exclusions, open questions with blocker status | Security/data/integration requirements when material |
| `ARCHITECTURE` | Architecture exit criteria + `quality/ARCHITECTURE_CHECKLIST.md` | `docs/ARCHITECTURE.md`, ADRs when needed | Boundaries, data ownership, contracts, failure behavior, no speculative infrastructure | Security/performance/observability depth grows with risk |
| `DESIGN` | Design exit criteria | `docs/DESIGN.md` or skip reason | Interaction surface, states, accessibility and responsive expectations defined | Visual QA criteria for UI work |
| `PLANNING` | `quality/DEFINITION_OF_READY.md` | Ticket docs under `docs/specs/` | Next ticket has outcome, scope, dependencies, acceptance criteria, validation expectations | Observability and rollout notes when risk warrants |
| `IMPLEMENTATION` | `quality/DEFINITION_OF_DONE.md` | Code/tests/docs/check output in derived project | Acceptance criteria satisfied, tests/checks run, docs/state updated | Architecture/security/accessibility reviews by risk |
| `VALIDATION` | Validation workflow gate | Review findings and check output | Material findings resolved, deferred with accepted risk, or blocking | Visual/accessibility/security/test review based on change |
| `RELEASE` | `quality/PRODUCTION_CHECKLIST.md` | Release note under `docs/releases/` | Scope, validation, risks, rollback, config, production decision recorded | Migrations, monitoring, alerts, backup/restore when applicable |

## Gate Procedure

1. Read the phase workflow.
2. Read expected artifacts.
3. Check required conditions.
4. Check contextual conditions based on risk.
5. Choose one result.
6. Update `.project/STATE.md` using `scripts/update-state.sh` when the result affects state.
7. Never claim a gate passed because a checklist file exists.

## Transition Effects

- `PASS`: phase may become `COMPLETED`; next phase may become `IN_PROGRESS`.
- `PASS_WITH_RISKS`: phase may advance only if risks are recorded.
- `FAIL`: phase remains or becomes `BLOCKED`.
- `NOT_APPLICABLE`: phase may become `SKIPPED` only with a reason.
