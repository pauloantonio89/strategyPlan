# Product / Functional Specification

## Purpose

Translate product and domain understanding into implementable, testable requirements. This is the functional contract for planning, implementation, validation, and release.

## When To Update

- Requirements, acceptance criteria, integrations, data expectations, or exclusions change.
- A ticket exposes a missing or ambiguous requirement.
- Validation finds a mismatch between implementation and intended behavior.

## What Belongs Here

- Capabilities, features, actors, business rules, data and integration requirements.
- Acceptance criteria that can be tested or reviewed.
- Security and operational requirements when they affect behavior.
- Explicit exclusions, uncertainties, conflicts, and open questions.

## What Does Not Belong Here

- Full architecture design; put it in `docs/ARCHITECTURE.md`.
- Ticket sequencing; put it in `docs/specs/`.
- UI composition details; put them in `docs/DESIGN.md`.

## Problem

- `<problem this spec addresses>`

## Goals

- `<goal>`

## Non-Goals

- `<non-goal>`

## Actors

- `<actor>`

## User Journeys

- `<journey>`

## Capabilities

| Capability | Outcome | Priority |
|---|---|---|
| `<capability>` | `<outcome>` | `<must/should/could>` |

## Features

- `<feature>`

## Business Rules

- `<rule>`

## Data Requirements

- `<data needed, source, retention/sensitivity when relevant>`

## Integrations

- `<system, contract, failure behavior>`

## Security Requirements

- `<auth/authz/data handling requirement>`

## Acceptance Criteria

- Given `<context>`, when `<action>`, then `<observable result>`.

## Explicit Exclusions

- `<not included>`

## Uncertainties

- `<uncertainty and impact>`

## Conflicts

- `<conflicting requirement or constraint>`

## Open Questions

- `<question, owner, blocker status>`
