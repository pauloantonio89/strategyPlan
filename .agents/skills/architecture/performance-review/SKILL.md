# Performance Review

## Purpose

Evaluate whether performance is appropriate for expected usage and risk.

## When to use

- A change affects hot paths, queries, rendering, background jobs, integrations, or resource usage.

## Inputs

- Expected load or usage.
- Implementation, tests, metrics, architecture notes.

## Procedure

1. Identify the user or system impact of latency, throughput, memory, cost, or contention.
2. Review obvious bottlenecks and scaling assumptions.
3. Prefer measurement or focused checks over speculation.
4. Recommend the smallest optimization or monitoring needed.
5. Record accepted risk when performance is intentionally deferred.

## Output

- Performance findings, checks, or monitoring recommendations.

## Quality criteria

- Performance work is proportional to need.
- Claims are measured or clearly labeled as hypotheses.

## Do not

- Prematurely optimize low-risk paths.
- Ignore expensive shared paths.
