# Workflow 08 - Release

## Objective

Verify production readiness, document risk, and prepare a release record.

## When To Use

- A validated change is ready for deployment, publication, or handoff.
- A release candidate needs final operational review.

## Required Inputs

- Completed validation results.
- `quality/PRODUCTION_CHECKLIST.md`
- Relevant migration/configuration/deployment notes.
- Current known risks and rollback options.

## Recommended Skills

- `delivery/release-readiness`
- `delivery/production-readiness`
- `delivery/observability-review`
- `delivery/post-release-review`
- External: `handoff`

## Activities

1. Run full validation suite appropriate to the stack.
2. Review migrations, backward compatibility, environment variables, secrets, authentication, and authorization.
3. Review logging, metrics, tracing/correlation, health checks, rate limits, backup/restore, monitoring, and alerts when applicable.
4. Confirm rollback strategy.
5. Record known risks and release decision.
6. Create a release note under `docs/releases/`.

## Artifacts Generated

- `docs/releases/RELEASE-TEMPLATE.md` copy for the release.
- Release validation evidence.
- Monitoring and rollback notes.

## Exit Criteria

- Production checklist passes or release is explicitly blocked.
- Release scope, validation, risks, configuration, rollback, monitoring, and approval/result are recorded.

## Quality Gate

`RELEASE` cannot be `COMPLETED` if production readiness fails.

## Blockers

- Failed required validation.
- Unreviewed migration or compatibility risk.
- Missing rollback plan for risky changes.
- Missing configuration, secret, monitoring, or alerting plan where applicable.

## Next Phase

`PRODUCTION` and `CONTINUOUS IMPROVEMENT`
