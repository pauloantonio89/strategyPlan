# Database Design

## Purpose

Design data persistence around domain truth, ownership, integrity, migration, and operational risk.

## When to use

- A change introduces or changes persisted data, schema, migrations, retention, or data access.

## Inputs

- Domain model, spec, architecture, project database/ORM rules.

## Procedure

1. Identify entities, invariants, ownership, and source of truth.
2. Choose the smallest schema/data change that preserves integrity.
3. Consider constraints, indexes, migrations, retention, privacy, and rollback.
4. Define data access patterns consistent with the project.
5. Define tests and migration validation.

## Output

- Data design notes, migration plan, ADR if material.

## Quality criteria

- Domain invariants are protected.
- Migration and rollback risk are understood.

## Do not

- Add a second data access pattern without an ADR.
- Store sensitive data without purpose and handling rules.
