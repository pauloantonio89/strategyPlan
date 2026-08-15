# Workflow 06 - Implementation

## Objective

Implement one reviewable unit at a time with rapid feedback loops and appropriate tests.

## When To Use

- A ready ticket exists and implementation can proceed without inventing material requirements.

## Required Inputs

- `PROJECT_RULES.md`
- `.project/STATE.md`
- current ticket/spec
- relevant ADRs
- existing code and tests

## Recommended Skills

- External: `implement`, `tdd`, `diagnosing-bugs`, `codebase-design`
- Internal architecture/design/product review skills as needed.

## Activities

1. Read canonical context, current ticket, relevant ADRs, and affected code.
2. Confirm Definition of Ready.
3. Add or update tests first when practical.
4. Implement the smallest coherent change.
5. Run focused tests and fix failures without hiding them.
6. Refactor only when it improves the touched work without expanding scope.
7. Run broader validation appropriate to risk.
8. Update docs and state when behavior, architecture, or decisions change.

## Artifacts Generated

- Application code or project files in the derived project.
- Tests.
- Documentation updates when needed.

## Exit Criteria

- Acceptance criteria pass by observation.
- Tests and checks appropriate to risk pass.
- Diff is reviewable and avoids unrelated refactors.
- Documentation reflects material changes.

## Quality Gate

`quality/DEFINITION_OF_DONE.md` must pass before validation/release.

## Blockers

- No ready ticket.
- Missing acceptance criteria.
- Failed tests or checks that are not understood.
- Required decision would silently change architecture or requirements.

## Next Phase

`VALIDATION`
