# Workflow 03 - Architecture

## Objective

Define the smallest architecture that satisfies the specification, project constraints, and risk profile.

## When To Use

- Technical boundaries, data ownership, integrations, deployment, or operational behavior need decisions.
- A change is hard to reverse or affects shared architecture.

## Required Inputs

- `PROJECT_RULES.md`
- `.project/STATE.md`
- `docs/SPEC.md`
- Existing code and relevant ADRs, when applicable.

## Recommended Skills

- `architecture/system-design`
- `architecture/api-design`
- `architecture/database-design`
- `architecture/integration-design`
- `architecture/security-review`
- `architecture/performance-review`
- External: `codebase-design`, `research`

## Activities

1. Reuse existing project patterns first.
2. Define component, module, API, data, auth, integration, async, observability, and deployment boundaries as applicable.
3. Review security, failure modes, performance, and operational risks.
4. Record hard-to-reverse or material decisions as ADRs.
5. Keep architecture proportional to current complexity and risk.

## Artifacts Generated

- `docs/ARCHITECTURE.md`
- relevant `docs/adr/ADR-NNN-*.md`

## Exit Criteria

- Implementation-blocking technical decisions are resolved.
- Relevant ADRs exist or are explicitly unnecessary.
- Architecture does not add speculative infrastructure.

## Quality Gate

Architecture must be sufficient for planning implementation without silently choosing stack, boundaries, data ownership, or integration behavior.

## Blockers

- Missing ADR for hard-to-reverse decisions.
- Unresolved security, data, or integration boundary.
- Architecture contradicts `PROJECT_RULES.md` or existing ADRs.

## Next Phase

`DESIGN`
