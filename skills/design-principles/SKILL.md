---
name: design-principles
description: Language-agnostic software design rules - SOLID, DRY vs premature abstraction, KISS, separation of concerns, dependency direction, module boundaries. Use when designing, structuring or refactoring code.
---

# Design principles

## Core
- **KISS.** Simplest design that meets today's requirements. No speculative generality (YAGNI).
- **Separation of concerns.** Keep I/O, business logic and presentation apart.
- **High cohesion, low coupling.** Things that change together live together.
- **Make illegal states unrepresentable.** Use types and constructors to prevent invalid data.

## SOLID, practically
- **S**ingle responsibility: one reason to change per module.
- **O**pen/closed: extend by adding, not by editing stable code.
- **L**iskov: subtypes must honor the base contract.
- **I**nterface segregation: small, consumer-owned interfaces.
- **D**ependency inversion: depend on abstractions at boundaries; inject dependencies.

### SOLID by paradigm
- Object-oriented languages apply SOLID with classes and interfaces.
- Go and similar languages use small consumer-owned interfaces and composition, not class hierarchies.
- Functional style expresses the same ideas with pure functions, small modules and dependencies passed as arguments.
- The paradigm is recorded in docs/dev/standards.md; the reviewer applies SOLID in that form.
- Do not force a pattern the language does not need.

## Dependency direction
- Business logic must not depend on frameworks, DB drivers or transport.
- Dependencies point inward: handlers/adapters -> services -> domain.
- Wrap third-party libraries behind a thin interface you own.

## DRY vs abstraction
- Duplicate until the third repeat, then extract.
- Abstract on shared *meaning*, not shared *shape*.

## Boundaries
- Validate and convert at the edge; the core works with clean types.
- Keep modules' public API minimal. Hide state.
- Prefer composition over inheritance.
- Immutable data by default; mutate in narrow, obvious places.

## Decision records
For choices with lasting cost (datastore, framework, protocol), write a short ADR: context, decision, alternatives, consequences.

## Checklist
- [ ] Each module has one clear job
- [ ] Core logic testable without network, DB or framework
- [ ] Dependencies injected, direction inward
- [ ] No abstraction without at least two real users
