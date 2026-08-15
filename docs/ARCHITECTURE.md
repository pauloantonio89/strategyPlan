# Architecture

## Purpose

Describe the current technical shape of the system: boundaries, responsibilities, data ownership, contracts, deployment assumptions, operational concerns, and important trade-offs.

## When To Update

- A material technical decision is made.
- Boundaries, contracts, deployment, data ownership, or operational behavior change.
- An ADR is accepted that affects the current architecture.

## What Belongs Here

- Current system context and component responsibilities.
- API, data, auth, integration, async, observability, security, performance, and deployment considerations.
- Failure modes and scaling assumptions.
- Links to relevant ADRs.

## What Does Not Belong Here

- Product goals or user value; put them in `docs/PRODUCT.md`.
- Detailed requirements; put them in `docs/SPEC.md`.
- Low-level implementation notes that belong in tickets or code comments.

## System Context

- `<system and external actors/systems>`

## Architectural Principles

- Prefer the smallest architecture that satisfies current requirements and risk.
- Reuse existing project patterns unless an ADR changes them.
- Make boundaries explicit where change, ownership, or risk justify it.

## Components

| Component | Responsibility | Owner | Notes |
|---|---|---|---|
| `<component>` | `<responsibility>` | `<owner>` | `<notes>` |

## Frontend

- `<not applicable or approach>`

## Backend

- `<not applicable or approach>`

## Data

- `<storage, ownership, migration, retention, sensitivity>`

## APIs

- `<contracts, versioning, compatibility, errors>`

## Authentication And Authorization

- `<authn/authz approach and boundaries>`

## Integrations

- `<external systems, contracts, failure behavior>`

## Async Processing

- `<queues/events/jobs or not applicable>`

## Observability

- Logs: `<useful events and redaction rules>`
- Metrics: `<business and technical metrics>`
- Tracing/correlation: `<request/correlation IDs when applicable>`
- Alerts: `<conditions that need action>`
- Health/readiness: `<signals>`

## Security

- `<trust boundaries, sensitive data, abuse cases>`

## Performance

- `<expected load, latency, throughput, proportional constraints>`

## Failure Modes

- `<failure and intended behavior>`

## Deployment

- `<deployment topology, environments, config>`

## Scaling Assumptions

- `<assumption>`

## Relevant ADRs

- `<ADR link>`
