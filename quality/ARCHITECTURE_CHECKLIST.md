# Architecture Checklist

Use this when a change affects boundaries, data ownership, integration contracts, deployment, or hard-to-reverse technical decisions.

## Required

- [ ] Change is consistent with `PROJECT_RULES.md`.
- [ ] Relevant ADRs are followed or a new ADR explains the change.
- [ ] Module/component boundaries are clear.
- [ ] Data ownership and source of truth are explicit.
- [ ] External contracts and failure behavior are defined.
- [ ] The solution avoids speculative infrastructure and unnecessary abstractions.

## When Applicable

- [ ] API versioning and compatibility are addressed.
- [ ] Migration and rollback paths are understood.
- [ ] Tenant, privilege, or trust boundaries are preserved.
- [ ] Observability covers important system behavior.
- [ ] Scaling assumptions are documented.
