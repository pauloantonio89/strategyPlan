# Integration Design

## Purpose

Design external system interactions with explicit contracts, failure behavior, and operational visibility.

## When to use

- A feature depends on third-party APIs, webhooks, events, files, queues, or existing systems.

## Inputs

- Spec, architecture, external docs/contracts, security requirements.

## Procedure

1. Identify producer, consumer, contract, ownership, and trust boundary.
2. Define authentication, authorization, validation, retries, timeouts, idempotency, and rate limits as applicable.
3. Define failure and degraded behavior.
4. Define logging, metrics, alerts, and runbook notes.
5. Record material contracts or risks.

## Output

- Integration notes in architecture/spec/ticket.

## Quality criteria

- Failure behavior is deliberate.
- Trust boundaries and operational signals are clear.

## Do not

- Assume an external system is always available.
- Log secrets or sensitive payloads.
