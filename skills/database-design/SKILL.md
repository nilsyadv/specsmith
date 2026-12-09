---
name: database-design
description: Language-agnostic database rules - schema and constraints, naming, versioned migrations, indexes, transactions, pooling and timeouts, data ownership, retention, personal data, seed data. Use when designing tables or collections, writing queries or migrations, or handling stored data.
---

# Database design

## Rules
1. **Constraints in the schema.** Use primary keys, foreign keys, unique, not-null and check constraints. Do not rely on app code alone.
2. **Name consistently.** Follow the project's existing naming for tables, columns, keys and indexes.
3. **Migrations are versioned files.** Never edit the schema by hand. Each migration is small, ordered and committed.
4. **Forward-safe, reversible where possible.** Old code must keep working while a migration runs. Add before you remove; split risky changes into steps. Ask before destructive changes.
5. **Index for real queries.** Add an index for a known query, foreign keys and filters. Check the plan. Do not add speculative indexes.
6. **No N+1.** Fetch related rows with joins or batched queries.
7. **Transactions for related writes.** Keep them short. State the isolation level needed and handle conflicts and retries.
8. **Own your data.** Each service owns its tables. Others read through its API or events, not its database.
9. **Retention and deletion.** For each kind of data record how long it is kept and how it is deleted or anonymised.
10. **Personal data in one place.** Keep personal data in clearly marked columns or tables, minimal, protected and never copied into logs.
11. **Parameterised queries only.** No string-built SQL.

## Operations
- **Pooling and timeouts.** Use a connection pool with a size limit set in standards.md. Set connect, query and lock timeouts.
- **Backups.** Know how backup and restore work for the data; an untested restore is not a backup.
- **Secrets.** Connection strings and passwords come from environment or a secret manager, never code.
- **Seed data.** Seed and fixture data is fake, repeatable and kept apart from production data.

## Queries
- Select only needed columns and rows; bound result sizes.
- Handle "not found" and constraint violations as expected errors (see error-handling).

## Checklist
- [ ] Constraints enforce the rules in the schema
- [ ] Migrations versioned, forward-safe, reversible where possible
- [ ] Every index maps to a real query
- [ ] No N+1 and no string-built SQL
- [ ] Transactions short, isolation stated
- [ ] Ownership, retention and personal data placement recorded
- [ ] Pool limits and timeouts set; secrets not in code
