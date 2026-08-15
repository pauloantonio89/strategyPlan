# Workflow 02 - Specification

## Objective

Create a verifiable functional contract from discovery context.

## When To Use

- A capability needs implementation, planning, validation, or review.
- Requirements exist only as conversation, notes, or assumptions.

## Required Inputs

- `docs/CONTEXT.md`
- `docs/PRODUCT.md`
- `docs/DOMAIN.md`
- Relevant research or stakeholder decisions.

## Recommended Skills

- `product/prd-analysis`
- `product/requirements-review`
- `product/acceptance-criteria`
- External: `to-spec`, `domain-modeling`

## Activities

1. Define actors, journeys, capabilities, and features.
2. Define business rules, data needs, integrations, security requirements, and exclusions.
3. Write acceptance criteria with observable outcomes.
4. Separate requirements, assumptions, uncertainties, conflicts, and open questions.
5. Identify missing decisions that block architecture, design, or implementation.

## Artifacts Generated

- `docs/SPEC.md`

## Exit Criteria

- Requirements are implementable and testable.
- Critical behavior has acceptance criteria.
- Implementation-blocking open questions are resolved or explicitly blocked.

## Quality Gate

`SPECIFICATION` must not become `COMPLETED` if open questions block implementation.

## Blockers

- Acceptance criteria are missing for required behavior.
- Requirements conflict with product goals or domain invariants.
- Security, data, or integration behavior is unspecified where material.

## Next Phase

`ARCHITECTURE`
