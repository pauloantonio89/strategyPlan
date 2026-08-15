# Domain Model

## Purpose

Define the business concepts, entities, rules, states, invariants, and ubiquitous language that implementation and tests must respect.

## When To Update

- A new core concept, entity, rule, or state appears.
- A business invariant changes.
- A term is ambiguous or used inconsistently.

## What Belongs Here

- Entities and value concepts.
- Business rules and invariants.
- State machines and transitions.
- Edge cases with domain meaning.
- Domain vocabulary.

## What Does Not Belong Here

- Storage schema details unless they express domain truth.
- UI layout details.
- Implementation tasks or tickets.

## Core Entities

| Entity | Description | Owner / Source Of Truth |
|---|---|---|
| `<entity>` | `<description>` | `<source>` |

## Concepts

- `<concept>`

## Invariants

- `<invariant that must always hold>`

## Business Rules

- `<rule>`

## State Transitions

```text
<state A> -> <state B>: <condition>
```

## Edge Cases

- `<edge case and expected domain behavior>`

## Domain Vocabulary

| Term | Meaning |
|---|---|
| `<term>` | `<meaning>` |
