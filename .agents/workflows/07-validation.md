# Workflow 07 - Validation

## Objective

Review implementation independently from the perspectives required by risk.

## When To Use

- Implementation is complete for a ticket, feature, or release candidate.
- A change touches shared behavior, security, architecture, UX, or operational readiness.

## Required Inputs

- Current ticket/spec and acceptance criteria.
- Implementation diff or changed files.
- Test results and validation output.
- Relevant ADRs, docs, and project rules.

## Recommended Skills

- `architecture/architecture-review`
- `architecture/security-review`
- `architecture/performance-review`
- `design/accessibility-review`
- `design/visual-qa`
- External: `code-review`

## Activities

1. Review code quality: bugs, readability, maintainability, failure handling.
2. Review spec compliance: behavior matches acceptance criteria and exclusions.
3. Review architecture compliance: boundaries, ADRs, project constraints.
4. Review security impact proportional to risk.
5. Review test adequacy: tests protect important behavior.
6. Review UX/visual/accessibility quality for user-facing changes.

## Artifacts Generated

- Review findings.
- Updated docs or tickets if gaps are found.

## Exit Criteria

- Material findings are resolved, deferred with explicit risk, or accepted by an authorized reviewer.
- Required checks pass or failures are documented as blockers.

## Quality Gate

Definition of Done passes and no unresolved release-blocking findings remain.

## Blockers

- Spec mismatch.
- Unreviewed high-risk security or architecture change.
- Tests are absent or weak for critical behavior.
- Accessibility/visual regressions in user-facing work.

## Next Phase

`RELEASE`
