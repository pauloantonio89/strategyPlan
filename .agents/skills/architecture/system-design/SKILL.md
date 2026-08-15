# System Design

## Purpose

Define the smallest coherent system structure that satisfies requirements and risk.

## When to use

- Architecture phase starts.
- A feature changes boundaries, deployment, data ownership, or major responsibilities.

## Inputs

- `PROJECT_RULES.md`, `docs/SPEC.md`, existing architecture, relevant ADRs.

## Procedure

1. Identify required capabilities and constraints.
2. Reuse existing architecture and patterns first.
3. Define components, responsibilities, boundaries, and ownership.
4. Address failure modes, observability, security, and operations proportional to risk.
5. Record material decisions in `docs/ARCHITECTURE.md` or an ADR.

## Output

- Updated architecture notes and ADR candidates.

## Quality criteria

- Boundaries are clear and justified.
- No speculative infrastructure is introduced.

## Do not

- Choose a stack for a project that has not required one.
- Add microservices, queues, repositories, or layers by habit.
