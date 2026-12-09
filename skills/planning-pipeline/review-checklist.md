# Senior review checklist

Review the technical design (or folder structure) against the approved baseline. Cite the section for every finding. Tag severity:
- `blocker`: wrong, unsafe, impossible or contradicts a requirement. Must fix.
- `major`: a gap or weak decision that will likely cause rework. Should fix.
- `minor`: improvement.

## 1. Completeness
- [ ] Every requirement (R/F/NFR) appears in the traceability table with a design section and test approach
- [ ] Every feature has approach, components, business-logic sample, validation and error cases
- [ ] Data model covers every entity the features need
- [ ] API covers every feature action, with auth, errors, idempotency, pagination
- [ ] Deployment, rollback, monitoring and testing are covered

## 2. No invention (hallucination check)
- [ ] No feature, requirement or constraint that the baseline does not contain
- [ ] Every decision cites a requirement; anything uncited is `UNJUSTIFIED`
- [ ] Every library, version, limit or price is `verified (source URL or logged test, date)`; a `verified` tag with no source or test is a finding; unverified claims are flagged, not hidden
- [ ] Detail matches the design depth recorded in the baseline: no hardening, tuning or tooling detail beyond it (over-depth is a finding); no required detail missing
- [ ] No assumption presented as fact; assumptions are listed and user-approved

## 3. Consistency
- [ ] Folder structure, architecture, data model, API and patterns agree with each other
- [ ] Terms match the glossary; names are consistent
- [ ] No two sections contradict

## 4. Feasibility and fit
- [ ] Stack suits the constraints (team skills, budget, deadline, must-use/must-avoid)
- [ ] NFR targets (load, latency, availability) are met by the design, with reasoning
- [ ] Architecture style justified; simpler alternative considered
- [ ] No over-engineering: each pattern solves a stated problem (see `skills/design-principles`)

## 5. Quality attributes
- [ ] Security: authn/authz, input validation, secrets, data protection (see `skills/security`)
- [ ] Errors and resilience: timeouts, retries, failure modes (see `skills/error-handling`)
- [ ] Observability: logs, metrics, health checks
- [ ] Testability: strategy uses `skills/testing/cases/`; failure paths covered
- [ ] Maintainability: boundaries, dependency direction, extensibility points where needed

## 6. Process
- [ ] Open items hold only `[agent-proposed]` items and `Amends` lines awaiting the user at the gate, each with who decides; none is `[open]` and blocking. (Items waiting for the gate are not defects; unlisted invention is.)
- [ ] Risks have mitigations and owners
- [ ] Build order is realistic and dependencies are explicit
- [ ] Definition of done is checkable
- Gate items are written in the document in gate format: one decision each, plain gloss, "if no", default, and a group item lists exactly what it covers. Bundled decisions are a major finding.
- Every `verified` claim names a log entry or URL present in `review-log.md`.

## Output format
One line per finding:
`<section>: <blocker|major|minor>: <problem>. Fix: <specific suggestion>.`
Then: counts of open blockers/majors and a verdict (`approved` or `changes requested`). If unsure, say what you could not verify. Never approve with an open blocker or major.
