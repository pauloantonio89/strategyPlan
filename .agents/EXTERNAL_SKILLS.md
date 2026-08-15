# External Skills Registry

Keep external skills traceable instead of copying them without provenance.

## Matt Pocock / skills

- Repository: https://github.com/mattpocock/skills
- Upstream checked: 2026-08-14
- Source paths checked:
  - `skills/engineering/grill-with-docs/SKILL.md`
  - `skills/engineering/to-spec/SKILL.md`
  - `skills/engineering/to-tickets/SKILL.md`
  - `skills/engineering/implement/SKILL.md`
  - `skills/engineering/tdd/SKILL.md`
  - `skills/engineering/diagnosing-bugs/SKILL.md`
  - `skills/engineering/code-review/SKILL.md`
  - `skills/engineering/codebase-design/SKILL.md`
  - `skills/engineering/domain-modeling/SKILL.md`
  - `skills/engineering/research/SKILL.md`
  - `skills/productivity/handoff/SKILL.md`

The upstream repository distinguishes user-invoked orchestrating skills from model-invoked reusable disciplines. Senior Engineering OS follows that split: `/project` is the local user-invoked orchestrator; upstream user-invoked skills are composed deliberately, not silently treated as always-on helpers.

## Integration Map

| Skill | Real upstream purpose | Invocation | Inputs / dependencies | Outputs | OS phase | Level | Local overlap and decision |
|---|---|---|---|---|---|---|---|
| `grill-with-docs` | Runs a grilling interview and uses `domain-modeling` to update glossary and ADRs as terms/decisions crystallize. | User-invoked; upstream disables model invocation. | Requires `grilling` and `domain-modeling`; needs a repo safe to write. | `CONTEXT.md` glossary entries and ADRs when the ADR bar is met. | DISCOVERY, ARCHITECTURE | OPTIONAL | Keep upstream optional. Local `brainstorming` remains lighter for early idea shaping. |
| `to-spec` | Synthesizes current conversation/context into a spec; does not interview. Also asks about test seams and expects issue tracker setup. | User-invoked. | Current conversation, codebase understanding, issue tracker setup, domain glossary, ADRs. | Spec published to configured tracker upstream; local canonical target is `docs/SPEC.md`. | SPECIFICATION | CORE | Keep upstream as main synthesis procedure; local `prd-analysis`, `requirements-review`, and `acceptance-criteria` complement OS gates. |
| `to-tickets` | Breaks a spec/plan/conversation into tracer-bullet tickets with blocking edges. | User-invoked. | Spec/plan/context; optional codebase exploration; issue tracker setup. | One ticket per local issue file or tracker issue. | PLANNING | CORE | Keep upstream as main ticketing procedure; local ticket template and Definition of Ready remain canonical constraints. |
| `implement` | Implements work from spec/tickets, uses `/tdd`, runs checks, then `/code-review`; upstream also says to commit. | User-invoked. | Ready spec/tickets, test seams, codebase, project checks. | Code, tests, review; upstream expects commit. | IMPLEMENTATION | CORE | Use for implementation but override commit behavior: Senior Engineering OS agents do not commit unless user authorizes. |
| `tdd` | Red-green loop for features/bugs with behavior tests at agreed seams. | Model-invoked and user-invoked. | `CONTEXT.md`, ADRs, agreed public seams. | Tests and minimal implementation per vertical slice. | IMPLEMENTATION | CORE | Keep upstream as main test-first discipline; local acceptance criteria define expected behavior. |
| `diagnosing-bugs` | Builds a tight red-capable feedback loop before hypothesis/fix; redacts secrets. | Model-invoked and user-invoked. | Bug report, codebase, reproducible command/test/harness. | Reproducer, minimized case, fix, regression test. | IMPLEMENTATION, VALIDATION | OPTIONAL | Keep upstream optional/conditional. Use only for bugs, failures, regressions, or slow behavior. |
| `code-review` | Reviews diff since a fixed point on Standards and Spec axes using parallel sub-agents. | Model-invoked and user-invoked. | Git fixed point, diff, spec source, standards docs, issue tracker optional. | Findings across standards and spec compliance. | VALIDATION | CORE | Keep upstream when Git context exists. Local architecture/security/visual reviews remain separate lenses. |
| `codebase-design` | Shared vocabulary for deep modules, interfaces, seams, adapters, leverage, locality, and testability. | Model-invoked and user-invoked. | Codebase/module design question. | Interface/seam design guidance; optional deepening references. | ARCHITECTURE, IMPLEMENTATION | OPTIONAL | Keep upstream as vocabulary/reference. Local `system-design` owns OS architecture artifacts and gates. |
| `domain-modeling` | Actively sharpens domain language, challenges fuzzy/conflicting terms, updates `CONTEXT.md`, and offers ADRs sparingly. | Model-invoked and user-invoked. | Existing `CONTEXT.md`, code, ADRs; creates glossary/ADR lazily. | Glossary updates and ADRs that pass upstream bar. | DISCOVERY, SPECIFICATION | CORE | Keep upstream as domain vocabulary discipline. Local `docs/DOMAIN.md` remains canonical broader domain model. |
| `research` | Investigates questions against high-trust primary sources and writes a cited Markdown file. | Model-invoked. | Research question; official docs/source/specs/first-party APIs. | Cited Markdown research note in repo convention. | DISCOVERY, ARCHITECTURE, VALIDATION | CORE | Keep upstream as research discipline. Local workflows decide when research is necessary. |
| `handoff` | Writes a handoff document for a fresh agent, referencing artifacts and redacting sensitive info. | User-invoked; upstream disables model invocation. | Current conversation and intended next session focus. | Handoff document, upstream default temp directory. | RELEASE, any long-running phase | CORE | Keep upstream. Local `docs/HANDOFF.md` defines when handoff is needed and how it relates to canonical docs. |

## Skills Not Integrated In V2

- `ask-matt`: useful router for upstream skills, but `/project` is the local OS router and must understand `STATE`.
- `triage`: overlaps with issue tracker state machines; defer until real tracker integration exists.
- `wayfinder`: useful for large multi-session planning; defer as OPTIONAL V3 candidate.
- `prototype`: useful for design questions; defer until design workflows need runnable prototype artifacts.
- `setup-matt-pocock-skills`: recommended when installing upstream skills, but not embedded into this template.

## Overlap Decisions

- No internal skills were removed in V2. They encode Senior Engineering OS artifacts, gates, and proportional-risk policy.
- `prd-analysis` is treated as a review/complement to upstream `to-spec`, not a competing spec generator.
- `acceptance-criteria` stays local because it binds tickets to OS readiness/done gates.
- `system-design` stays local because upstream `codebase-design` focuses on module/interface vocabulary, not full phase architecture artifacts.
- `security-review`, `architecture-review`, and `production-readiness` stay local because they implement OS-specific gates.
- `brainstorming` stays optional because upstream `grill-with-docs` is heavier, user-invoked, and depends on other upstream skills.

## Integration Rules

1. Record source attribution and upstream commit/version when installing.
2. Keep upstream semantics intact unless a local ADR explains divergence.
3. Prefer composition:

```text
workflow
  -> upstream skill where installed and appropriate
  -> internal OS skill/checklist
  -> canonical artifact
  -> gate result
  -> STATE transition
```

4. Do not copy upstream content into this repository unless licensing, version, and maintenance ownership are explicit.
5. If a skill name collides with a built-in tool or local skill, document the invocation prefix here.
6. Upstream instructions that commit, publish, or modify external trackers require explicit user authorization in this OS.
