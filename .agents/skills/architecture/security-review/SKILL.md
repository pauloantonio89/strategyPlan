# Security Review

## Purpose

Review security risk introduced or affected by a change.

## When to use

- A change touches trust boundaries, auth, user input, sensitive data, files, callbacks, dependencies, or exposed surfaces.

## Inputs

- Spec, architecture, changed files, security checklist.

## Procedure

1. Identify assets, actors, trust boundaries, and abuse cases.
2. Review authentication, authorization, validation, data exposure, and secret handling.
3. Check relevant risks: injection, XSS, CSRF, SSRF, tenant isolation, rate limits, callbacks, uploads, dependencies.
4. Verify logs and errors do not expose sensitive data.
5. Report required fixes or accepted risks.

## Output

- Security findings and checklist result.

## Quality criteria

- Risk is concrete and tied to behavior.
- Mitigation or acceptance is explicit.

## Do not

- Apply enterprise compliance by default.
- Ignore material trust-boundary changes because the project is small.
