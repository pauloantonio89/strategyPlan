# Engineering Operating System

This repository uses a gated engineering workflow for AI-assisted development. It is a stack-agnostic template, not an application starter.

## Canonical Sources

Before making material changes, inspect the relevant canonical documents:

- `PROJECT_RULES.md`
- `.project/STATE.md`
- `.agents/workflows/`
- `.agents/roles/`
- `.agents/EXTERNAL_SKILLS.md`
- `docs/CONTEXT.md`
- `docs/PRODUCT.md`
- `docs/DOMAIN.md`
- `docs/SPEC.md`
- `docs/ARCHITECTURE.md`
- `docs/DESIGN.md`
- `docs/adr/`
- `quality/`
- `scripts/`

## Workflow

The default lifecycle is:

1. Discovery
2. Specification
3. Architecture
4. Design
5. Planning
6. Implementation
7. Validation
8. Release

Do not silently bypass a phase or quality gate. A phase can be `SKIPPED` only when `.project/STATE.md` records why the skip is safe.

The default user-invoked entry point is `/project`, defined at `.agents/skills/core/project/SKILL.md`. It orchestrates phase resolution, workflow selection, skill selection, artifact updates, gate execution, and state transitions.

## Separation Of Concerns

- `AGENTS.md` is the constitution and global operating rules.
- Skills describe how to execute focused tasks.
- Workflows define phase order, dependencies, inputs, outputs, and gates.
- Roles define review lenses and disciplinary criteria.
- Docs are canonical project memory.
- ADRs record hard-to-reverse architectural decisions.
- `PROJECT_RULES.md` stores project-specific constraints.
- `.project/STATE.md` stores current pipeline state.
- Quality gates define verifiable conditions for advancing.
- Scripts and CI enforce checks where practical.

Never put the whole operating system into this file. Never put complete phase workflows inside a skill. Never turn roles into fictional personas.

## Core Principle

Use rigor proportional to risk. A trivial text-only change should not require a full PRD rewrite. A regulated financial workflow, tenant boundary, migration, or authentication change needs deeper specification, architecture, security review, and release readiness.

## Engineering Rules

- Do not invent requirements.
- Distinguish facts, assumptions, uncertainties, risks, blockers, and decisions.
- Never silently violate an ADR.
- Prefer small, reviewable vertical slices.
- Bugs should be reproduced before being fixed whenever practical.
- Implementation must include tests appropriate to risk.
- Review code quality separately from spec compliance.
- Preserve existing project conventions unless an explicit architectural decision changes them.
- Avoid unnecessary abstractions and speculative infrastructure.
- Prefer clear module boundaries and small public interfaces with cohesive internal behavior.
- Keep documentation synchronized with material decisions.
- Do not hide errors behind silent fallbacks.
- Do not claim checks passed unless they were executed.
- Do not mark a phase `COMPLETED` unless the phase quality gate passed.
- Use `scripts/update-state.sh` for simple state edits when practical.

## Before Implementation

Confirm that:

- scope is sufficiently understood;
- acceptance criteria exist;
- relevant architecture decisions are documented or explicitly unnecessary;
- relevant UX/API interaction states are defined for user-facing work;
- dependencies and risks are known;
- `quality/DEFINITION_OF_READY.md` passes for the ticket.

## After Implementation

Run checks appropriate to the stack and risk:

- focused tests;
- broader tests when shared behavior changed;
- lint/typecheck/build when available;
- code review;
- spec review;
- architecture/security/test review when applicable;
- docs and state updates when material behavior changed.

## Before Release

Run the project validation commands and complete `quality/PRODUCTION_CHECKLIST.md`. Record the release with `docs/releases/RELEASE-TEMPLATE.md`.
