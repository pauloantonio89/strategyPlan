# Visual QA

## Purpose

Check implemented UI against design intent and detect visual regressions.

## When to use

- A UI change is ready for validation or release.

## Inputs

- Running UI or screenshots.
- `docs/DESIGN.md`, existing design patterns, acceptance criteria.

## Procedure

1. Inspect primary viewports and important states.
2. Check layout, hierarchy, spacing, typography, color, controls, and consistency.
3. Check text overflow, overlap, responsiveness, empty/error/loading/success states.
4. Compare against existing patterns and design notes.
5. Report visible regressions and release blockers.

## Output

- Visual QA findings and screenshots or references when available.

## Quality criteria

- Review includes actual rendered output when possible.
- Findings distinguish polish issues from blockers.

## Do not

- Approve UI from code reading alone when rendering is possible.
- Ignore mobile or long-content states.
