# Workflow 01 - Discovery

## Objective

Turn an initial idea into enough product, domain, and context understanding to write a useful specification.

## When To Use

- A project or feature starts from an idea, request, vague problem, or incomplete context.
- Existing context is stale or contradicted by new evidence.

## Required Inputs

- Initial idea or business request.
- Existing documents and codebase, when applicable.
- Known stakeholders, users, systems, and constraints.

## Recommended Skills

- `product/brainstorming`
- `product/product-discovery`
- External: `grill-with-docs`, `research`, `domain-modeling`

## Activities

1. Clarify problem, users, outcomes, constraints, risks, and non-goals.
2. Identify domain terminology, entities, rules, states, and invariants.
3. Research unknowns with primary sources when they materially affect decisions.
4. Separate facts, assumptions, uncertainties, open questions, and decisions.
5. Record only meaningful architectural decisions as ADRs.

## Artifacts Generated

- `docs/CONTEXT.md`
- `docs/PRODUCT.md`
- `docs/DOMAIN.md`
- relevant `docs/research/*`

## Exit Criteria

- Problem, actors, outcomes, non-goals, constraints, and core vocabulary are explicit.
- Open questions are recorded with blocker status.
- Discovery risk is proportional to project risk.

## Quality Gate

Discovery is complete when the context is sufficient to produce `docs/SPEC.md` without inventing important requirements.

## Blockers

- Unknown user or problem.
- Contradictory goals with no recorded decision.
- Missing domain rule that would change implementation behavior.

## Next Phase

`SPECIFICATION`
