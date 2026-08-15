# Production Readiness Checklist

Use this before release. Items are stack-agnostic; mark not applicable with a short reason.

## Required

- [ ] Tests pass.
- [ ] Lint passes when configured.
- [ ] Typecheck passes when configured.
- [ ] Build passes when configured.
- [ ] Release scope is documented.
- [ ] Known risks are documented.
- [ ] Rollback strategy is understood.
- [ ] Required configuration is documented without secret values.
- [ ] Authentication and authorization changes were reviewed.
- [ ] Production decision is recorded.

## When Applicable

- [ ] Migrations were reviewed and tested.
- [ ] Backward compatibility was verified.
- [ ] Environment variables are configured.
- [ ] Secrets are stored safely.
- [ ] Logging is useful and redacted.
- [ ] Business and technical metrics are defined.
- [ ] Tracing or correlation/request IDs support investigation.
- [ ] Health/readiness checks exist.
- [ ] Rate limits protect exposed surfaces.
- [ ] Backup and restore paths are known.
- [ ] Monitoring and alerts cover critical behavior.
- [ ] Deployment and post-release verification steps are documented.
