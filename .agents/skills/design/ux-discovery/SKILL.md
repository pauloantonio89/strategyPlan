# UX Discovery

## Purpose

Translate product goals into user journeys, flows, constraints, and interaction risks.

## When to use

- A user-facing, operator-facing, API, or CLI interaction needs definition before implementation.

## Inputs

- Product goals, users, spec, domain model, existing UX patterns.

## Procedure

1. Identify users, goals, entry points, and success moments.
2. Map primary and risky flows.
3. Define user decisions, system feedback, and failure paths.
4. Capture loading, empty, error, success, validation, and degraded states.
5. Update `docs/DESIGN.md`.

## Output

- UX flow notes and state definitions.

## Quality criteria

- Flows are specific enough for implementation.
- Important edge states are not left to JSX or handler code to invent.

## Do not

- Treat design as only visual styling.
- Skip API/operator usability without justification.
