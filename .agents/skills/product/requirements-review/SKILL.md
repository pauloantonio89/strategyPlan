# Requirements Review

## Purpose

Check whether requirements are clear, testable, consistent, and aligned with product/domain intent.

## When to use

- Before completing SPECIFICATION.
- Before marking a ticket ready.

## Inputs

- `docs/SPEC.md`.
- Relevant product, domain, architecture, and design docs.

## Procedure

1. Check each requirement has an observable behavior or reviewable condition.
2. Find contradictions, vague terms, and hidden assumptions.
3. Confirm exclusions and non-goals are explicit.
4. Identify missing security, data, integration, and operational behavior when material.
5. Produce required changes or readiness verdict.

## Output

- Requirements review notes.
- Updated requirements or blocker list.

## Quality criteria

- Requirements can drive tickets and tests.
- Blockers are concrete.

## Do not

- Approve requirements that require implementation guesses.
- Expand scope without recording the decision.
