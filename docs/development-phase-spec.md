# specsmith development phase: spec (design record)

Status: BUILT on 2026-12-10 (plugin version 0.3.0). The plugin files are the source of truth now; this file is the design record. Section 6 (plan-phase backlog) is NOT built yet.
Tags: `[decided]` the user answered; `[proposed]` my default, waiting for the user's yes or edit.

## 0. Overview
Development runs from the approved planning output (`output/`). It covers three product functions: development, test-case writing, initial unit testing.

```
dev-start check -> standards-setup (once) -> per milestone:
  brief -> tests first (test-writer) -> build -> unit run -> review -> fix loop (max 3) -> MILESTONE GATE
```

## 1. Decided so far
- [decided] One milestone at a time; the user approves each. Milestones come from the approved design (TDD section 13, `output/HANDOFF.md`).
- [decided] A separate `test-writer` agent writes failing tests from the design and acceptance criteria before any code. It never reads the implementation. The builder makes them pass and may not edit or weaken them; a wrong-looking test becomes a change request to the test-writer.
- [decided] ~~Initial unit testing only, no integration tests~~ **superseded 2026-12-10** by the testing standard (dimension 9, section 5). The test-writer writes all test levels; each milestone runs the unit tests (formatter, linter, unit tests) and reports acceptance-criteria gaps. Integration and API tests run when their dependencies are available; the report says which ran and which were skipped and why. End-to-end tests stay out.
- [decided] Failure loop: auto-fix up to 3 rounds, then stop and show the user the failing output.
- [decided] Nothing is committed unless the user asks.
- [decided] The main session checks agent reports against the real files (sha256 of test files before and after the builder runs; claimed edits must exist).
- [decided] A design problem found in development stops the work and asks the user; a design change goes through the planning change flow, never a quiet edit.
- [decided] System style and internal structure (microservices, layered, hexagonal...) are read from the approved design, not re-asked.

## 2. Standards setup (once, before milestone 1) [proposed, shown to the user]
Writes `docs/dev/standards.md`, frozen with a sha256 at approval. Builder, test-writer and reviewer read it; the reviewer checks code against it.
- Ask only what is unsettled, one decision per question, plain words, a recommended option, "I don't know yet":
  - Code paradigm: object-oriented, functional or mixed. Suggestion by language: Go = small interfaces and composition; Java or C# = object-oriented with dependency injection; TypeScript or Python = pure functions for business rules, objects at the edges.
  - Patterns the design leaves open (repository, dependency injection, factory, events).
- Settle once: error handling and error types, logging format and what is never logged, function and file size limits, comment and doc rules, test naming and structure, dependency approval, commit message style, formatter and linter commands.
- Principles written into the file: DRY with the rule of three (extract on the third repeat; duplication is cheaper than the wrong abstraction), KISS, YAGNI, composition over inheritance, business logic free of frameworks, no premature optimisation.
- Existing code conventions win over plugin defaults. A conflict between the user's choice and a plugin default is shown, not resolved silently.
- Enforcement: linter config, the import-direction check from the approved folder structure, and a reviewer checklist generated from the standards file.

## 3. The eleven areas

### 3.1 Existing code (brownfield) [proposed]
- `dev-start` detects the situation: `output/HANDOFF.md` present = planned path. No handoff but a codebase present = adopt mode.
- Adopt mode: the researcher maps the project's conventions (naming, layout, error style, test style, tooling) into a draft `standards.md`; the user confirms it. Existing conventions win.
- Before changing existing code that has no tests, the test-writer adds characterization tests (they record current behaviour) and the user sees them first.
- A large feature in an existing project goes through planning for that feature only (`/specsmith:plan-init`), then development. Small changes use the light flows in 3.2.

### 3.2 Bug-fix and refactor flows (no full plan) [proposed]
- Bug fix: researcher reproduces and finds the cause; test-writer writes a failing regression test; builder fixes; unit run; reviewer; user approves. Follows `playbooks/bug-fix.md`.
- Refactor: no behaviour change. Tests must pass before and after; characterization tests first where tests are missing; one kind of refactor per change.
- Escalation: if the change touches more than one component, changes a public API, or needs a design decision, stop and use the planned path.

### 3.3 Git flow [proposed]
- At milestone start, offer to create a branch named `<type>/<milestone-id>-<short-slug>`; the user says yes or no.
- Commit only after the milestone gate and only on the user's request; message style comes from `standards.md` (default Conventional Commits unless the project uses another).
- Pull request only on request. Never force-push or commit straight to the main branch (the existing pre-tool-use hook already blocks force-push). Follows skill `git-workflow`.

### 3.4 Hooks for this phase [proposed]
- Frozen-file guard (pre-tool-use): blocks edits to approved files listed in `docs/dev/frozen.txt` (approved design under `output/`, `standards.md`, and test files while `DEV-STATE.md` says the phase is `build`). Exit code 2 blocks.
- Existing post-tool-use formatter stays. The linter runs at the unit-run step, not on every edit.
- Hooks are guardrails, not security: they cannot tell which agent is writing. The hash check by the main session remains the real control.
- Session-start hook also prints the current `DEV-STATE.md` summary.

### 3.5 Dependencies [proposed]
- The builder never adds a dependency silently (existing hard stop). A proposal states: name, purpose, standard-library or existing alternative, licence, latest version verified from the registry or docs (source, date), maintenance state, and results of the language's vulnerability check (for example `govulncheck`, `npm audit`, `pip-audit`).
- The user approves; the decision goes to `docs/dev/dependencies.md`. A dependency already approved and verified in the design needs no new approval, but its version is re-verified. Versions are pinned.

### 3.6 Security and performance [proposed]
- The security-auditor runs on a milestone that touches authentication, outside input, secrets, cryptography, personal data, a new dependency or network exposure, and always on the last milestone.
- Performance: the baseline's targets (NFRs) are mapped to milestones. This phase checks only what a unit test can show. Anything needing load or a running system that was not run is listed in the milestone report as "not verified (reason)", not silently skipped. No optimising without a measured need.

### 3.7 Definition of done (every milestone) [proposed]
A milestone reaches the user only when all are true:
1. Tests were written first and shown failing, then passing.
2. All unit tests pass; formatter and linter are clean (real output shown).
3. No test was weakened (hash check against the test-writer's files).
4. Every acceptance criterion maps to a test; gaps are listed.
5. Reviewer has no open blocker or major; security-auditor too when required.
6. Code follows `standards.md`; no TODOs, debug code or secrets.
7. Docs for the milestone are updated (see 3.10).
8. `DEV-STATE.md` is current, and a diff summary is shown.
9. The quality scorecard (section 5) has no open blocker or major.

### 3.8 Resuming [proposed]
- `DEV-STATE.md` records: current milestone, current step (brief, tests, build, unit run, review, fix round n, gate), fix-round counters, sha256 of test files and frozen files, files touched, open questions.
- `dev-start` reads it, re-checks the hashes, reports any drift (files changed outside the flow), and continues from the recorded step. It never restarts silently; unexplained drift is shown to the user.

### 3.9 Evals [proposed]
`evals/development-pipeline.md`, same style as the planning evals. Cases: refuses to start without an approved design; tests are written before code; builder tries to weaken a test; claimed edit missing from files; three failed fix rounds stop and ask; milestone gate needs an explicit yes; unsettled paradigm is asked, settled style is not re-asked; adopt mode follows existing conventions; dependency proposed with sources; security-auditor triggered by auth; resume after interruption with drift; design problem stops work; unknown language needs an adapter.

### 3.10 Docs [proposed]
- Each milestone updates only the documentation the approved design and folder structure name (README section, API description if the design has one, doc comments on exported items per `standards.md`). No new doc folders are invented.
- Doc updates are part of the definition of done and the reviewer checks them.

### 3.11 Multiple languages [proposed]
- `standards.md` has a table: path or module -> language -> adapter -> formatter, linter and test commands. Each module uses its own adapter.
- A language with no adapter: the researcher drafts `skills/language-adapters/<lang>.md` from the language's official style guide (source and date cited, from `_template.md`), the user approves it, and until then the project's existing conventions plus the generic rules apply.

## 4. What the build will create (not built yet)
- `skills/development-pipeline/` (SKILL.md, templates: dev-state, standards, dependencies, milestone-report).
- `skills/quality-standards/` (index of the 13 dimensions) and six new standards skills: `performance`, `database-design`, `scalability-reliability`, `observability`, `documentation`, `devops-deployment`. Extend `design-principles` (SOLID by paradigm).
- Agent: `test-writer`. Updated: `router`, `planner` (milestone brief), `builder` (cannot touch tests, follows standards), `reviewer` (checks standards and definition of done), `security-auditor` (triggers), `researcher` (adopt mode, adapter drafts).
- Commands: `/specsmith:dev-start`, `/specsmith:dev-status`, `/specsmith:dev-approve <milestone>`.
- Hooks: frozen-file guard, `DEV-STATE.md` in session-start.
- `evals/development-pipeline.md`; updates to `README.md`, `CLAUDE.md`, memory.

## 5. Quality dimensions (the user's 13) [proposed]
The user listed 13 quality dimensions. Numbering follows the user's list (7 = database, 8 = scalability). Each dimension is covered at three points: a **standard** (a skill the builder follows), a **plan checkpoint** (decided in planning, so development only follows it) and a **review check** (the reviewer looks for it). Dimensions 2, 6 and 11 are decided in the plan phase, as the user said.

| # | Dimension | Standard (skill) | Plan phase decides | Development / review checks |
|---|---|---|---|---|
| 1 | Code quality and readability | `code-style` (exists) | - | naming, function size, no dead code, `standards.md` followed |
| 2 | Architecture and design | `design-principles` (exists) | **Yes**: TDD sections 3, 5, 9 | code matches the approved structure and dependency direction; import check |
| 3 | SOLID principles | `design-principles` "SOLID, practically" (exists; extend: apply by paradigm, e.g. interfaces and composition in Go, no forced class hierarchies) | paradigm in `standards.md` | reviewer checks responsibilities, abstractions, dependency direction |
| 4 | Error handling | `error-handling` (exists) | TDD section 10 | no swallowed errors, context added, one place logs, safe messages |
| 5 | Performance and optimisation | **new** `performance` | NFR targets in the baseline, TDD hot paths | measure before optimising; no N+1 or unbounded work; targets that were not measured are listed as not verified |
| 6 | Security | `security` (exists) | **Yes**: TDD needs a **Security approach** section (see 6) | auditor triggers (3.6), input validation, secrets, auth, dependency scan |
| 7 | Database design and data management | **new** `database-design` | TDD section 6 | migrations, constraints, indexes for real queries, transactions, naming, retention, no secrets or personal data in the wrong place |
| 8 | Scalability and reliability | **new** `scalability-reliability` | targets and failure modes in TDD | timeouts on every outside call, bounded retries with backoff, idempotency, graceful shutdown, health checks, backpressure, no hidden shared state |
| 9 | Testing | `testing` + `testing/cases/` (exist; extend with the rules below) | TDD section 11 | see "Testing standard" below; test-writer writes, builder cannot weaken, reviewer checks the map |
| 10 | Logging and monitoring | **new** `observability` | TDD section 10 | structured logs, correlation id, levels, no secrets or personal data, metrics and health endpoints named in the design |
| 11 | API design | `api-design` (exists) | **Yes**: TDD section 8 | endpoints, errors, idempotency and versioning match the approved design |
| 12 | Documentation and maintainability | **new** `documentation` | docs the design names | README and doc comments per `standards.md`, changelog of decisions, no stale docs |
| 13 | Deployment and DevOps | **new** `devops-deployment` | TDD section 12 | config from environment, no hard-coded secrets or hosts, health endpoints, reproducible build and run, container or CI files **only if the design names them** |

#### Testing standard (dimension 9) [decided 2026-12-10, user's list]
- Unit tests for business logic.
- Integration tests for the database and external dependencies (use real or containerised dependencies, not mocks of the thing being tested).
- API-level tests against the running API.
- Edge cases and invalid inputs (from `testing/cases/`).
- Concurrent execution tested where the design has shared state or parallel work.
- Failure and recovery scenarios (dependency down, timeout, crash and restart, duplicate or lost message, retry).
- "Meaningful coverage" = **requirement coverage first** [decided]: every acceptance criterion and every failure case in the design maps to a test; line coverage of business logic is reported as information, with uncovered lines explained. No fixed percentage unless the user sets one.
- Tests never depend on execution order: each test sets up and cleans its own data, no shared mutable state, run with random order or shuffle where the language supports it (for example Go `-shuffle=on`), and parallel-safe.
- Levels per milestone: all levels are written; unit tests always run; integration and API tests run when their dependencies are available. The milestone report lists ran / skipped / why. Skipped tests are never reported as passed.

How it works in development:
- A new skill `quality-standards` is the index: dimension -> skill -> plan checkpoint -> review check. The standards step (section 2) records, per dimension, what applies to this project and what is `n/a` with a reason.
- The reviewer returns a short **quality scorecard** per milestone: for each applicable dimension, `ok`, a finding, or `n/a (reason)`. A dimension is never silently skipped.
- Definition of done (3.7) gains item 9: the scorecard has no open blocker or major.
- Deployment and CI: building pipelines or deploying stays out of scope. Development checks that the code is deployable (dimension 13); pipeline files are created only when the approved design lists them.

## 6. Plan-phase backlog (collected now, built when we tune planning) [proposed]
The user said planning is fine-tuned later. These come from the 13 dimensions:
- TDD template gets a **Security approach** section: which standard is followed (for example OWASP Top 10 plus ASVS level), threat model summary, authentication and authorisation model, secrets handling, data protection, dependency policy, accepted risks.
- TDD template gets explicit sections or checkpoints for performance targets, scalability and failure modes, observability (logs, metrics, health), and database standards (migrations, indexes, retention), so the senior review checks each.
- `review-checklist.md` section 5 expands from five lines to cover all 13 dimensions, with design-depth awareness (outline depth lists, does not design, the hardening items).
- Requirements intake asks the user about the dimensions it cannot assume: expected load and growth, availability, data sensitivity and retention, compliance, monitoring needs.
- Architecture (2) and API design (11) stay in planning; development never re-decides them.

## 7. Testing phase (separate phase after development) [decided that it exists; contents proposed]
The user chose a separate testing phase after development. It checks the finished product against the approved requirements, not milestone by milestone. It answers: does the whole system meet the baseline (R, F, NFR), and what is known to be wrong?

```
readiness check -> test plan (GATE T1) -> write missing tests -> execute -> triage -> report (GATE T2)
```

### 7.1 Entry
- All milestones are approved in `DEV-STATE.md`, and the approved design is unchanged (hash check).
- The system starts with the documented start command from the design (TDD section 12). If it does not start, the phase stops and says what is missing. It never repairs the product itself.

### 7.2 Steps [proposed]
1. **Readiness check:** start command works, dependencies (database, broker) are available, test data setup exists. Reports what is missing.
2. **Test plan** (`docs/test/test-plan.md`): maps every requirement, acceptance criterion, failure case and NFR to a test type, environment, data and a pass criterion taken from the baseline (no invented thresholds). **GATE T1:** the user approves the plan.
3. **Write missing tests:** the `test-writer` adds what milestone testing did not cover: whole-system end-to-end flows, load and performance tests against the NFR numbers, security tests, resilience and fault tests from the design's failure cases, a regression suite. It follows the same independence rule (writes from the design, not from the code).
4. **Execute:** a new read-only `test-runner` agent runs the suites in order (unit, integration, API, end-to-end, resilience, performance, security, concurrency or race checks) and returns real output, not summaries. It never edits product code.
5. **Triage:** each failure is classified: product bug, test bug, environment problem, or design gap. Product bugs go to the bug-fix flow (section 3.2) and return for a re-run; design gaps stop and ask the user (planning change flow). Fix loop: up to 3 rounds, then stop and show the user. A test that passes and fails on re-run is flagged flaky (re-run 3 times to classify) and is reported, never hidden.
6. **Report and GATE T2:** `docs/test/test-report.md`, a requirement-by-requirement table (pass, fail, not run, with reason), NFR results as measured numbers against targets, security findings by severity, flaky and skipped lists, known issues. The user decides: accept, fix more, or stop. The phase does not release anything.

### 7.3 Rules [proposed]
- Results are real command output with dates; a claimed pass with no output counts as not run.
- Never delete, skip or weaken a test to make it pass; a wrong test is fixed in the open and logged.
- Test code is reviewed by the `reviewer` like product code.
- Test data is isolated and disposable: no production data, no real secrets or personal data, cleaned up after the run.
- Load and security tests run only against the local or test environment, never a live system.
- Depth follows the design depth from planning: `outline` runs readiness, end-to-end and security basics and lists load and fault tests as "not designed at this depth"; `standard` and `full` run all steps.

### 7.4 Files and pieces (not built yet)
- State and docs: `docs/test/TEST-STATE.md`, `test-plan.md`, `test-report.md`, `defects.md`.
- New: `skills/testing-phase/` (SKILL.md and templates), agent `test-runner`, commands `/specsmith:test-start`, `/specsmith:test-status`, `/specsmith:test-approve <T1|T2>`, eval cases (stop when the system does not start, thresholds come from the baseline, no test deleted to go green, flaky flagged, claimed pass without output rejected, design gap stops work, never runs against a live system).
- Updated: `router` (testing requests), `test-writer` (phase scope), `README.md`, `CLAUDE.md`, session-start hook shows `TEST-STATE.md`.

## 8. Not covered here (deliberately)
Pipeline and deployment implementation (beyond the checks in dimension 13), and release. (End-to-end, load and security testing now belong to the testing phase, section 7.) (existing `playbooks/release.md` stays as is).
