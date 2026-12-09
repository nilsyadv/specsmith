---
name: quality-standards
description: Index of the 13 quality dimensions, mapping each to its standard skill, where it is decided and the reviewer check, plus the quality scorecard. Use when planning standards, building a milestone or reviewing one.
---

# Quality standards

## Index
| # | Dimension | Standard skill | Decided in | Reviewer check |
|---|---|---|---|---|
| 1 | Code quality and readability | code-style | development | Clear names, small functions, matches project style |
| 2 | Architecture and design | design-principles | plan | Code follows the approved design and dependency direction |
| 3 | SOLID principles | design-principles | development | SOLID applied in the paradigm recorded in standards.md |
| 4 | Error handling | error-handling | development | No swallowed errors, context added, timeouts set |
| 5 | Performance and optimisation | performance | development | Targets measured or reported as not measured; no N+1 |
| 6 | Security | security | plan (approach), development | Input validated, secrets safe, authz checked |
| 7 | Database design and data management | database-design | development | Constraints, safe migrations, real-query indexes |
| 8 | Scalability and reliability | scalability-reliability | development | Timeouts, bounded retries, idempotency, limits |
| 9 | Testing | testing | development | Requirement coverage, failure cases, no order dependence |
| 10 | Logging and monitoring | observability | development | Structured logs, no secrets, key metrics |
| 11 | API design | api-design | plan | Contract matches the approved design |
| 12 | Documentation and maintainability | documentation | development | Docs updated in the same change |
| 13 | Deployment and DevOps | devops-deployment | development | Config from env, reproducible run, rollback stated |

## Quality scorecard
For each milestone the reviewer returns one line per applicable dimension:
`<n> <name>: ok | <finding with severity> | n/a (reason)`
- A dimension is never silently skipped. Use `n/a` with a reason.
- Blockers and majors must be zero for the milestone's definition of done.
- `docs/dev/standards.md` records which dimensions apply and which are n/a, each with a reason.

## Using the standards
- The builder reads the skills that apply before coding.
- Existing code conventions win over these defaults.
- The user's `docs/dev/standards.md` beats these defaults.
- If a standard needs a value that is unknown, ask; do not invent it.

## Checklist
- [ ] Applicable dimensions listed in standards.md with reasons for n/a
- [ ] Builder read the matching skills
- [ ] Reviewer returned a scorecard line for every applicable dimension
- [ ] No blockers or majors open
