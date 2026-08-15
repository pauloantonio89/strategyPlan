# Engineering OS Evolution

This template should evolve from observed need, not from interesting ideas in isolation.

## Change Path

```text
observed problem
  -> evidence
  -> proposal
  -> minimum change
  -> validation in a real project
  -> incorporation into core
```

## Evidence Standard

A proposed rule, skill, gate, or workflow change should identify:

- the repeated problem it prevents or improves;
- where the problem was observed;
- why existing rules or skills are insufficient;
- the smallest change likely to help;
- how success will be checked in a real project.

## Skills And Rules Must Pay Rent

If a skill or rule does not improve repeatability, quality, security, or efficiency, it probably should not exist. Avoid adding process because it feels senior. Senior quality means decisions appropriate to context, risk, and cost.

## Categories

### CORE

Always available in the Engineering OS. CORE items should be broadly useful across project types.

### OPTIONAL

Installed when context requires them. Examples include stack-specific testing, cloud-specific deployment, compliance, or domain-specific review.

### PROJECT-SPECIFIC

Belongs to a derived project, not the Engineering OS. Examples include project commands, domain rules, vendor choices, and local architecture constraints.

## Anti-Patterns

- Coding before understanding.
- Giant prompts.
- Giant skills.
- Speculative architecture.
- Premature abstractions.
- Unnecessary microservices.
- Unnecessary repositories, services, or interfaces.
- Rewriting working code without reason.
- Silently changing requirements.
- Ignoring existing patterns.
- Saying "tests passed" without running tests.
- Fake confidence.
- Creating fallback behavior to hide bugs.
- TODO as a substitute for implementation.
- Adding dependencies unnecessarily.
- Generating documentation that nobody maintains.
- Checkbox theater.

## Adoption Rule

A change can enter CORE only after it has been validated in at least one real project or is necessary for the template to remain internally consistent.
