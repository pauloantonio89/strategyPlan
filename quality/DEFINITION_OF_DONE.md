# Definition Of Done

Done answers: is the change actually ready, not merely coded?

## Required

- [ ] Acceptance criteria are satisfied by observation.
- [ ] Relevant automated tests pass, or absence of tests is justified by risk.
- [ ] Lint/typecheck/build pass when available.
- [ ] Code review findings are resolved or explicitly accepted.
- [ ] Spec compliance was reviewed.
- [ ] Documentation was updated when behavior, architecture, or operation changed.
- [ ] No unresolved critical regression remains.
- [ ] `.project/STATE.md` is updated when phase, ticket, gate, risk, or blocker changed.

## When Applicable

- [ ] Architecture compliance was reviewed against ADRs and boundaries.
- [ ] Security impact was reviewed.
- [ ] Test adequacy was reviewed for critical behavior.
- [ ] Accessibility and visual quality were reviewed.
- [ ] Observability was added or verified.
- [ ] Backward compatibility and migration behavior were verified.

## Not Done If

- Tests are claimed without being run.
- Failing checks were hidden, skipped, or weakened without explicit approval.
- The implementation changes requirements or architecture silently.
