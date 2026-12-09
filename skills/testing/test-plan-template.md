# Test plan: <feature>

**Goal:** <one sentence>
**Scope / non-goals:** <what is and is not covered>
**Risk level:** low | medium | high  (high = money, auth, PII, data loss)

## Applicable case categories
Tick those that apply (see `cases/`).
- [ ] validation  - [ ] boundaries  - [ ] errors  - [ ] auth
- [ ] concurrency - [ ] data        - [ ] api     - [ ] time

## Cases
| ID | Category | Given | When | Then | Level (unit/int/e2e) | Done |
|----|----------|-------|------|------|----------------------|------|
| T1 | validation | empty input | submit | rejected with clear error | unit | [ ] |
| T2 | boundaries | list with 1 item | process | returns 1 result | unit | [ ] |
| T3 | errors | dependency times out | call | error wraps cause, no hang | int | [ ] |

## Environment and data
<fixtures, fakes, containers, seed data, clock control>

## Exit criteria
- [ ] All rows implemented and passing
- [ ] Regression tests for known bugs
- [ ] No flaky tests
- [ ] CI green
