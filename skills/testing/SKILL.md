---
name: testing
description: Language-agnostic testing standards - test pyramid, naming, arrange-act-assert, mocks vs fakes, determinism, regression tests - plus a generic test-case library. Use when writing, reviewing or planning tests.
---

# Testing

## Principles
1. **Regression test per bug.** Write it first; it must fail for the right reason.
2. **Test behavior, not implementation.** Refactors should not break tests.
3. **Deterministic.** Control time, randomness, network, filesystem and ordering. No flaky tests; fix or delete.
4. **Fast feedback.** Many unit tests, fewer integration, few end-to-end (pyramid).
5. **Independent.** Tests do not share state or depend on order.

## Structure
- Name: `<unit>_<scenario>_<expected>` or the language's idiom.
- Arrange - Act - Assert, one behavior per test.
- Table/parameterized tests for many inputs of one behavior.
- Assert on outcomes that matter; avoid over-specified mocks.

## Test doubles
- Prefer **fakes** (in-memory implementations) and real objects over mocks.
- Mock only at boundaries you do not own (network, clock, third-party services).
- Never mock the code under test.

## Levels
| Level | Scope | Use for |
|---|---|---|
| Unit | one function/class | logic, edge cases |
| Integration | several modules, real DB/queue in container | wiring, queries, contracts |
| End-to-end | whole system | a few critical user journeys |

## Coverage
Coverage finds untested code; it does not prove quality. Chase meaningful cases, not a number. Critical paths need failure-path tests.

## Testing standard (all levels)
1. Unit tests for business logic.
2. Integration tests for the database and external dependencies, using real or containerised dependencies, not mocks of the thing under test.
3. API-level tests against the running API.
4. Edge cases and invalid inputs (see cases/).
5. Concurrent execution tested where there is shared state or parallel work.
6. Failure and recovery scenarios: dependency down, timeout, crash and restart, duplicate or lost message, retry.
7. Meaningful coverage means requirement coverage first: every acceptance criterion and failure case maps to a test. Line coverage of business logic is reported as information, with uncovered lines explained. No fixed percentage unless the user sets one.
8. Tests never depend on execution order: own data setup and cleanup, no shared mutable state, random order or shuffle where the language supports it, parallel-safe.
9. Skipped tests are never reported as passed.

## Case library
Pick applicable categories from `cases/`:
`validation`, `boundaries`, `errors`, `auth`, `concurrency`, `data`, `api`, `time`.
Fill `test-plan-template.md` per feature, then turn rows into tests.

## Checklist
- [ ] Happy path, boundaries and failure paths covered
- [ ] Regression test for every fixed bug
- [ ] No sleeps, real network or wall-clock dependence
- [ ] Tests pass locally and in CI
