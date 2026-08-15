# Product Design

## Purpose

Define user experience before implementation invents it implicitly. Design includes visual UI where applicable, but also interaction design, information architecture, accessibility, and API/operator usability.

## When To Update

- User flows, screens, states, accessibility, navigation, or interaction patterns change.
- A user-facing feature is added.
- Validation finds UX, accessibility, or visual inconsistency.

## What Belongs Here

- Users and journeys from a UX perspective.
- Information architecture, hierarchy, user flows, screens/views, components, states, responsiveness, keyboard behavior, accessibility, and visual QA notes.
- Criteria for skipping visual design.

## What Does Not Belong Here

- Product strategy; put it in `docs/PRODUCT.md`.
- Implementable functional requirements; put them in `docs/SPEC.md`.
- Component implementation details unless they affect UX contract.

## Skip Criteria

DESIGN can be `SKIPPED` only when the change has no meaningful user, operator, API, CLI, or system interaction surface. A backend-only API can usually skip visual UI design, but should still define API usability, errors, and operational interactions.

## UX Principles

- `<principle>`

## Users And Journeys

- `<user and journey>`

## Information Architecture

- `<navigation, grouping, hierarchy, findability>`

## User Flows

```text
<entry point> -> <step> -> <outcome>
```

## Screens / Views

| View | Purpose | Primary Actions | States |
|---|---|---|---|
| `<view>` | `<purpose>` | `<actions>` | `<states>` |

## Component Strategy

- `<reuse, patterns, design system notes>`

## Interaction Patterns

- `<forms, destructive actions, keyboard, validation, feedback>`

## States

### Loading

- `<state>`

### Empty

- `<state>`

### Error

- `<state>`

### Success

- `<state>`

### Validation

- `<state>`

### Partial / Degraded

- `<state>`

## Responsive Behavior

- `<breakpoints or content-driven rules>`

## Accessibility

- Semantics: `<notes>`
- Keyboard navigation: `<notes>`
- Focus management: `<notes>`
- Labels and instructions: `<notes>`
- Contrast and motion: `<notes>`

## Visual QA Notes

- `<what to inspect before release>`
