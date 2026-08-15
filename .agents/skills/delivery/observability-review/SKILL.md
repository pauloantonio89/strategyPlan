# Observability Review

## Purpose

Ensure important system behavior can be understood during normal operation and incident investigation.

## When to use

- A change affects production behavior, integrations, jobs, errors, user journeys, or critical business events.

## Inputs

- Spec, architecture, implementation, release plan, existing observability patterns.

## Procedure

1. Identify business and technical signals that matter.
2. Review logs for usefulness, redaction, and correlation/request IDs when applicable.
3. Review metrics, health/readiness, alerts, and investigation paths.
4. Check that errors are actionable.
5. Recommend the smallest observability improvement needed.

## Output

- Observability findings and required signals.

## Quality criteria

- Signals help answer real operational questions.
- Sensitive data is protected.

## Do not

- Treat observability as only infrastructure.
- Mandate OpenTelemetry or a vendor without project context.
