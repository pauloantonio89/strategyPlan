# API Design

## Purpose

Design APIs that are understandable, stable, testable, and aligned with domain behavior.

## When to use

- A ticket introduces or changes HTTP, GraphQL, RPC, CLI, event, or SDK contracts.

## Inputs

- Spec, domain model, architecture constraints, existing API patterns.

## Procedure

1. Define consumers, use cases, and compatibility expectations.
2. Model resources/actions around domain language.
3. Specify request, response, error, auth, pagination, idempotency, and versioning behavior as applicable.
4. Define validation and failure behavior.
5. Link contract to tests and docs.

## Output

- API contract notes in spec/architecture/ticket.

## Quality criteria

- Consumers can integrate without guessing.
- Errors are actionable and consistent.

## Do not

- Invent a new API style when project rules already define one.
- Hide authorization or validation decisions.
