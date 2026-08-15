# Accessibility Review

## Purpose

Review whether interactions are usable with assistive technologies, keyboard navigation, and accessible visual constraints.

## When to use

- User-facing UI, forms, navigation, modals, dynamic content, or visual states change.

## Inputs

- UI implementation or design, `docs/DESIGN.md`, accessibility expectations.

## Procedure

1. Check semantics, labels, headings, and relationships.
2. Check keyboard navigation and focus management.
3. Check color contrast, motion, and responsive text behavior.
4. Check error, validation, loading, and success announcements where relevant.
5. Report blockers and improvements by risk.

## Output

- Accessibility review findings.

## Quality criteria

- Findings are actionable and tied to user impact.
- Critical accessibility blockers are not deferred silently.

## Do not

- Treat accessibility as visual contrast only.
- Require enterprise-level audits for trivial non-UI changes.
