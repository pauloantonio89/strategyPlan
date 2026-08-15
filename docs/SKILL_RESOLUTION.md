# Skill Resolution

This document explains how a coding agent chooses skills in Senior Engineering OS. It is intentionally simple: no runtime engine, no DSL, no scoring system.

## Inputs

Skill selection considers:

- current phase from `.project/STATE.md`;
- user request;
- current ticket;
- complexity and risk;
- project type;
- available artifacts;
- blockers;
- explicit user instruction.

## Skill Levels

### CORE

Available in practically every project:

- `core/project`
- `product/product-discovery`
- `product/requirements-review`
- `product/acceptance-criteria`
- `architecture/system-design`
- `architecture/architecture-review`
- `architecture/security-review`
- `delivery/production-readiness`
- upstream `to-spec`
- upstream `to-tickets`
- upstream `implement`
- upstream `tdd`
- upstream `code-review`
- upstream `domain-modeling`
- upstream `research`
- upstream `handoff`

### OPTIONAL

Loaded when context requires them:

- `product/brainstorming`
- `product/prd-analysis`
- `architecture/api-design`
- `architecture/database-design`
- `architecture/integration-design`
- `architecture/performance-review`
- `design/ux-discovery`
- `design/information-architecture`
- `design/ui-design`
- `design/design-system`
- `design/accessibility-review`
- `design/visual-qa`
- `delivery/release-readiness`
- `delivery/observability-review`
- `delivery/post-release-review`
- upstream `grill-with-docs`
- upstream `diagnosing-bugs`
- upstream `codebase-design`

### PROJECT-SPECIFIC

Created in a derived project when local domain knowledge is needed. Examples:

- `municipal-protocol-domain`
- `billing-rules`
- `healthcare-integration`
- `printer-routing`

Do not put this knowledge in Senior Engineering OS core.

## Resolution Rules

- User-invoked upstream skills are recommended or invoked only when the user explicitly uses them or when `/project` is acting as the user-invoked orchestrator.
- Model-invoked upstream skills may be selected when their trigger fits and they are installed.
- Internal skills complement upstream skills and canonical artifacts.
- Prefer the narrowest skill that covers the current activity.
- If a skill is not installed, continue with the local workflow and record the missing optional capability.
- Manual override is allowed, but if it would violate an important gate the agent must warn first.

## Phase Examples

| Situation | Skill selection |
|---|---|
| `DISCOVERY` + new vague idea | `product/brainstorming`, `product/product-discovery`, optional upstream `grill-with-docs` |
| `DISCOVERY` + unclear domain terms | upstream `domain-modeling`, `product/product-discovery` |
| `SPECIFICATION` + context exists | upstream `to-spec`, `product/requirements-review`, `product/acceptance-criteria` |
| `ARCHITECTURE` + external integration | `architecture/integration-design`, `architecture/security-review`, upstream `research` when external docs matter |
| `ARCHITECTURE` + module seam question | upstream `codebase-design`, `architecture/system-design` |
| `DESIGN` + visual interface | `design/ux-discovery`, `design/information-architecture`, `design/ui-design`, `design/accessibility-review` |
| `PLANNING` + spec ready | upstream `to-tickets`, `product/acceptance-criteria` |
| `IMPLEMENTATION` + new feature | upstream `implement`, upstream `tdd`, upstream `codebase-design` when seams are unclear |
| `IMPLEMENTATION` + bug report | upstream `diagnosing-bugs`, then upstream `tdd` for regression tests |
| `VALIDATION` + code changes | upstream `code-review`, `architecture/architecture-review`, `architecture/security-review` by risk |
| `VALIDATION` + visual change | `design/visual-qa`, `design/accessibility-review` |
| `RELEASE` + production candidate | `delivery/release-readiness`, `delivery/production-readiness`, `delivery/observability-review` |

## Overlap Policy

- Keep an internal skill when it encodes Senior Engineering OS gates or artifact expectations.
- Reduce an internal skill when upstream owns the main procedure.
- Prefer upstream when it is more specific and installed.
- Keep upstream optional when it depends on a setup the project has not completed.
