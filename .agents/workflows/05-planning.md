# Workflow 05 - Planning

## Objective

Break the specification into small, reviewable vertical slices or tracer bullets.

## When To Use

- A spec or capability needs implementation sequencing.
- Work must be split for review, testing, or independent delivery.

## Required Inputs

- `docs/SPEC.md`
- `docs/ARCHITECTURE.md`
- `docs/DESIGN.md` when applicable.
- Relevant ADRs and project constraints.

## Recommended Skills

- `product/acceptance-criteria`
- External: `to-tickets`, `codebase-design`

## Activities

1. Map `SPEC -> capability -> feature -> ticket -> implementation -> tests`.
2. Prefer tickets with observable behavior over horizontal layers.
3. Identify dependencies, blockers, risks, and out-of-scope items.
4. Define acceptance criteria, technical notes, expected tests, and observability expectations.
5. Keep ticket size proportional to risk and reviewability.

## Artifacts Generated

- `docs/specs/TICKET-TEMPLATE.md`
- feature or ticket documents under `docs/specs/`

## Exit Criteria

- The next implementation ticket has clear outcome, scope, dependencies, acceptance criteria, and expected validation.
- Risky dependencies are explicit.

## Quality Gate

The next ticket must satisfy `quality/DEFINITION_OF_READY.md`.

## Blockers

- Tickets only describe technical layers without observable behavior.
- Acceptance criteria or dependencies are missing.
- Architecture or design decisions needed for implementation are unresolved.

## Next Phase

`IMPLEMENTATION`
