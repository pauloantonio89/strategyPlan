# Architecture Review

## Purpose

Review whether a change respects boundaries, ADRs, project rules, and the current architecture.

## When to use

- During VALIDATION for changes affecting shared structure, data, integrations, deployment, or hard-to-reverse decisions.

## Inputs

- Changed files or design.
- `PROJECT_RULES.md`, `docs/ARCHITECTURE.md`, relevant ADRs.

## Procedure

1. Compare the change to project constraints and ADRs.
2. Check boundaries, data ownership, integration contracts, and dependencies.
3. Identify unnecessary abstractions or speculative infrastructure.
4. Check operational and migration implications.
5. Report findings by severity.

## Output

- Architecture review findings and required fixes.

## Quality criteria

- Findings cite concrete files/docs/decisions.
- Review is proportional to risk.

## Do not

- Re-design the system without a reason.
- Block low-risk work on theoretical purity.
