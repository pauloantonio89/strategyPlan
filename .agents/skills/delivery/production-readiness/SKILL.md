# Production Readiness

## Purpose

Review whether a release can operate safely in production.

## When to use

- Before deployment, publication, or operational handoff.

## Inputs

- `quality/PRODUCTION_CHECKLIST.md`, architecture, release notes, validation results.

## Procedure

1. Review tests, build, migrations, compatibility, config, secrets, auth, and authorization.
2. Review logging, metrics, tracing/correlation, health, rate limits, backup/restore, monitoring, and alerts as applicable.
3. Confirm rollback plan and post-release checks.
4. Mark not-applicable items with reasons.
5. Record approval, blocker, or accepted risk.

## Output

- Production readiness result.

## Quality criteria

- Operational risk is visible.
- Stack/vendor choices are not assumed.

## Do not

- Require vendor-specific observability by default.
- Release with unknown rollback for high-risk changes.
