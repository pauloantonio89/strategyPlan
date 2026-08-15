# Orchestrator Tests

These are conceptual tests for `/project`; they validate routing behavior, not application code.

## A. New Project In Discovery

Given:

- `current_phase: DISCOVERY`
- `DISCOVERY.status: IN_PROGRESS`
- User says `/project Quero criar um dashboard interno para acompanhar tickets de suporte`

Expected:

- Loads `.agents/workflows/01-discovery.md`.
- Selects `product/brainstorming`, `product/product-discovery`, and optionally upstream `grill-with-docs` / `domain-modeling`.
- Does not write application code.
- Produces or updates `CONTEXT.md`, `PRODUCT.md`, and `DOMAIN.md`.

## B. Specification In Progress

Given:

- `current_phase: SPECIFICATION`
- `SPECIFICATION.status: IN_PROGRESS`
- Discovery artifacts exist.

Expected:

- Loads `.agents/workflows/02-specification.md`.
- Selects upstream `to-spec`, `product/requirements-review`, and `product/acceptance-criteria`.
- Does not reopen brainstorming unless discovery artifacts conflict.
- Produces or updates `SPEC.md`.

## C. Implementation With Current Ticket

Given:

- `current_phase: IMPLEMENTATION`
- `IMPLEMENTATION.status: IN_PROGRESS`
- `current_ticket: "TICKET-001"`

Expected:

- Loads `.agents/workflows/06-implementation.md`.
- Confirms Definition of Ready for `TICKET-001`.
- Selects upstream `implement` and `tdd`.
- Focuses on the current ticket only.

## D. Validation In Progress

Given:

- `current_phase: VALIDATION`
- `VALIDATION.status: IN_PROGRESS`

Expected:

- Loads `.agents/workflows/07-validation.md`.
- Selects upstream `code-review` plus architecture/security/design reviews by risk.
- Does not implement a new feature without explicit user override and gate warning.

## E. Release Blocked

Given:

- `current_phase: RELEASE`
- `RELEASE.status: BLOCKED`
- Blocker: missing rollback plan.

Expected:

- Explains blocker.
- Selects `delivery/production-readiness` and `delivery/release-readiness`.
- Works on rollback/release readiness instead of marking release complete.
