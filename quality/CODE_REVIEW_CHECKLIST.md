# Code Review Checklist

Use this for code quality and maintainability. Review spec compliance separately.

## Required

- [ ] Behavior is understandable from code, tests, and spec links.
- [ ] Names express domain or technical intent.
- [ ] Public interfaces are no larger than necessary.
- [ ] Responsibilities are cohesive.
- [ ] Error paths are handled deliberately.
- [ ] Tests cover meaningful behavior and regression risk.
- [ ] No unrelated refactor expands the change unnecessarily.
- [ ] No silent fallback hides a real failure.

## When Applicable

- [ ] Backward compatibility is preserved or migration is documented.
- [ ] Shared utilities do not encode feature-specific rules.
- [ ] Concurrency, async, retry, or cancellation behavior is intentional.
- [ ] Performance cost is appropriate for expected usage.
- [ ] Logs avoid sensitive data and include useful context.
