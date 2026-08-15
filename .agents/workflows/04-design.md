# Workflow 04 - Design

## Objective

Define user, operator, API, or interface experience before implementation invents it implicitly.

## When To Use

- A change affects screens, flows, navigation, forms, errors, accessibility, APIs, CLIs, or operational interactions.

## Required Inputs

- `docs/PRODUCT.md`
- `docs/SPEC.md`
- `docs/ARCHITECTURE.md` when technical constraints affect UX.
- Existing design system or UI patterns, when applicable.

## Recommended Skills

- `design/ux-discovery`
- `design/information-architecture`
- `design/ui-design`
- `design/design-system`
- `design/accessibility-review`
- External: design or prototype skills when installed.

## Activities

1. Define users, journeys, user flows, information architecture, and hierarchy.
2. Define screens/views, component reuse, interaction patterns, and destructive actions.
3. Define loading, empty, error, success, validation, and degraded states.
4. Define responsiveness, keyboard navigation, accessibility, and visual consistency.
5. Define skip justification when no meaningful interaction surface exists.

## Artifacts Generated

- `docs/DESIGN.md`

## Exit Criteria

- Important interaction paths and states are specified enough for implementation and review.
- Accessibility and responsive behavior are considered where applicable.
- `SKIPPED` has an explicit reason when design is not needed.

## Quality Gate

User-facing implementation must not start while important UX states are undefined.

## Blockers

- Missing error, empty, loading, validation, or destructive-action behavior for a relevant flow.
- No accessibility or keyboard behavior where applicable.
- Visual design being skipped without justification.

## Next Phase

`PLANNING`
