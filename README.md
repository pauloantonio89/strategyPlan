# Senior Engineering OS

Senior Engineering OS is a stack-agnostic template for running AI-assisted software projects with senior engineering discipline. It is not an application, framework, or product starter. It is the operating system around a project: shared context, phase workflows, focused skills, quality gates, and lightweight automation.

## Problem It Solves

Coding agents often move from idea directly to code. That creates hidden requirements, implicit architecture, invented UX, weak tests, and release risk. This template makes agents identify the current phase, use the right documents and skills, and pass quality gates before advancing.

## Principles

- Rigor proportional to risk.
- Requirements, assumptions, uncertainties, and decisions stay separate.
- Work moves in small vertical slices with observable outcomes.
- Documentation exists to guide action, not to create ceremony.
- Senior quality means context-appropriate judgment, not maximum complexity.
- The template stays agnostic about stack, cloud, database, and framework.

## Pipeline

```text
IDEA
  -> DISCOVERY
  -> SPECIFICATION
  -> ARCHITECTURE
  -> DESIGN
  -> PLANNING
  -> IMPLEMENTATION
  -> VALIDATION
  -> RELEASE
  -> PRODUCTION
  -> CONTINUOUS IMPROVEMENT
```

The tracked phases are the eight workflow phases under `.agents/workflows/`. Production and continuous improvement are outcomes handled by release notes, post-release review, and template evolution.

## Structure

- `AGENTS.md`: repository constitution and global rules for agents.
- `PROJECT_RULES.md`: project-specific stack, constraints, commands, and forbidden changes.
- `.project/STATE.md`: current project phase, artifacts, blockers, risks, and gate state.
- `.agents/workflows/`: phase order, inputs, outputs, exit criteria, gates, blockers, and next phase.
- `.agents/skills/`: focused procedures for product, architecture, design, and delivery tasks.
- `.agents/roles/`: review lenses, not fictional personas.
- `.agents/EXTERNAL_SKILLS.md`: planned composition with external skill libraries.
- `docs/`: canonical project memory.
- `docs/adr/`: architectural decision records.
- `docs/specs/`: ticket templates and feature/spec slices.
- `docs/releases/`: release templates and release records.
- `quality/`: objective readiness, done, review, security, and production gates.
- `scripts/`: lightweight local validation and project bootstrap.

## Quick Start

```bash
./scripts/bootstrap-project.sh \
  --name "Protocol Alerts" \
  --type "dashboard" \
  --description "Detect anomalous municipal service behavior"
```

Then:

1. Fill remaining placeholders in `PROJECT_RULES.md`.
2. Invoke `/project` with the first project idea.
3. Keep `.project/STATE.md` updated as phases move.
4. Do not begin implementation until `quality/DEFINITION_OF_READY.md` passes for the current ticket.
5. Run `bash scripts/check.sh` before release or pull request review.

## Using /project

`/project` is the main user-invoked orchestrator. It reads `STATE`, selects the current workflow, selects only relevant skills, produces or updates the right artifacts, evaluates the phase gate, and updates `STATE` when evidence supports a transition.

Examples:

```text
/project Quero criar um dashboard interno para acompanhar tickets de suporte
/project continue
/project implemente o ticket atual
/project valide esta entrega
```

Expected behavior:

- If `STATE` says `DISCOVERY`, `/project` starts discovery and does not write application code.
- If `STATE` says `SPECIFICATION`, `/project` works on requirements and acceptance criteria instead of reopening brainstorming without evidence.
- If `STATE` says `IMPLEMENTATION` and `current_ticket` is set, `/project` focuses on that ticket.
- If `STATE` says `VALIDATION`, `/project` reviews and validates instead of implementing a new feature.
- If a phase is `BLOCKED`, `/project` explains the blocker and works to resolve it.

Manual override is allowed. The user can explicitly request a phase or skill. If the override would violate an important quality gate, the agent must warn before proceeding.

## How Codex Should Use This Template

Before material changes, Codex should read `AGENTS.md`, `PROJECT_RULES.md`, `.project/STATE.md`, the relevant workflow, the current ticket/spec, relevant ADRs, and the affected code. It should choose the smallest appropriate workflow path, apply rigor proportional to risk, evaluate the relevant quality gate, and update state/docs when decisions or behavior change.

## External Skills

The template is designed to compose with external skills instead of copying them blindly. The Matt Pocock skill mapping is documented in `.agents/EXTERNAL_SKILLS.md`. When installing or adapting an external skill, record source, version or commit, phase, invocation style, overlap, and local complementary skills.

## Creating Internal Skills

Internal skills live at:

```text
.agents/skills/<category>/<skill>/SKILL.md
```

Every skill should define purpose, when to use it, inputs, procedure, output, quality criteria, and things not to do. Keep skills small. If a skill does not improve repeatability, quality, security, or efficiency, it probably does not belong in core.

## Evolving The OS

Changes to the template follow `docs/ENGINEERING_OS_EVOLUTION.md`:

```text
observed problem -> evidence -> proposal -> minimum change -> real-project validation -> core adoption
```

Rules and skills must pay rent. Prefer CORE for always-useful mechanics, OPTIONAL for context-specific capabilities, and PROJECT-SPECIFIC for rules that belong only to one derived project.
