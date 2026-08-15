# State Transitions

This validates the conceptual phase movement for the example.

## DISCOVERY

- Status: `IN_PROGRESS` -> `COMPLETED`
- Gate result: `PASS_WITH_RISKS`
- Risk: overdue rule and status vocabulary need confirmation.
- Artifacts: `CONTEXT.md`, `PRODUCT.md`, `DOMAIN.md`

## SPECIFICATION

- Status: `IN_PROGRESS` -> `COMPLETED`
- Gate result: `PASS_WITH_RISKS`
- Risk: TICKET-003 remains blocked until overdue rule is confirmed.
- Artifact: `SPEC.md`

## ARCHITECTURE

- Status: `IN_PROGRESS` -> `COMPLETED`
- Gate result: `PASS`
- Artifact: `ARCHITECTURE.md`
- ADR: not required for V1 constraints.

## DESIGN

- Status: `IN_PROGRESS` -> `COMPLETED`
- Gate result: `PASS`
- Artifact: `DESIGN.md`

## PLANNING

- Status: `IN_PROGRESS` -> `COMPLETED`
- Gate result: `PASS_WITH_RISKS`
- Risk: overdue ticket remains blocked.
- Artifact: `TICKETS.md`

## Implementation Boundary

The example intentionally stops before implementation. No application code is created.
