---
name: testing-phase
description: The testing phase after development - checks the finished system against the approved requirements with a user-approved test plan, whole-system end-to-end, load and performance, security, resilience and regression tests, a read-only test runner, failure triage and a final report with two user gates. Use when all milestones are done or the user asks to test the whole system. Governs /specsmith:test-start, /specsmith:test-status and /specsmith:test-approve.
---

# Testing phase

Runs after development. It answers: does the whole system meet the approved baseline (R, F, NFR), and what is known to be wrong? It follows the golden rules of `planning-pipeline` (never assume or invent, newcomer-friendly questions, only the main session talks to the user, check agent reports, read-only reviewers). Templates are in `${CLAUDE_SKILL_DIR}/templates/`.

```
readiness check -> test plan (GATE T1) -> write missing tests -> execute -> triage -> report (GATE T2)
```

State lives in `docs/test/TEST-STATE.md`. It does not release anything.

## Hard rules
1. Results are real command output with dates. A claimed pass with no output counts as **not run**.
2. Never delete, skip or weaken a test to make it pass. A wrong test is fixed in the open and logged in `defects.md`.
3. Pass criteria come from the baseline and the design (NFR numbers, acceptance criteria). Never invent a threshold; a missing one is a question to the user.
4. The phase never edits product code. Product bugs go to the bug-fix flow of `development-pipeline`, with the user's approval.
5. Test data is isolated and disposable: no production data, no real secrets or personal data; cleaned up after the run.
6. Load, fault and security tests run only against the local or test environment, never a live system. If the target environment is unclear, ask.
7. Test code is reviewed by `reviewer` like product code.
8. Depth follows the design depth from planning: `outline` runs readiness, end-to-end and security basics and lists load and fault tests as "not designed at this depth"; `standard` and `full` run every step.

## Step T0: entry and readiness (`/specsmith:test-start`)
1. All milestones approved in `docs/dev/DEV-STATE.md`; the approved design and standards still match their hashes. Otherwise stop and show what differs.
2. The system starts with the start command named in the design (TDD section 12). Check: start command works, dependencies (database, broker) are available, test data setup exists. Report anything missing; do not repair the product.
3. Create `docs/test/TEST-STATE.md` from the template.

## Step T1: test plan and GATE T1
`planner` writes `docs/test/test-plan.md` from `${CLAUDE_SKILL_DIR}/templates/test-plan.template.md`: every requirement, acceptance criterion, failure case and NFR mapped to a test type, environment, data and a pass criterion from the baseline; what is out of scope at this depth, with reasons. The `reviewer` checks the plan for gaps. The user approves it at **Gate T1** (`/specsmith:test-approve T1`).

## Step T2: write missing tests
`test-writer` adds what milestone testing did not cover: whole-system end-to-end flows, load and performance tests against the NFR numbers, security tests (authentication and authorisation abuse cases, input handling, dependency scan results), resilience and fault tests from the design's failure cases, a regression suite. It writes from the design, not from the code. The main session records test-file hashes and adds them to `docs/dev/frozen.txt`.

## Step T3: execute
The read-only `test-runner` runs the suites in order: unit, integration, API, end-to-end, resilience, performance, security, concurrency or race checks. It returns real output per suite (command, exit code, output excerpt, duration, date), and the ran, skipped and failed lists. The main session checks that every planned test appears in the results.

## Step T4: triage
Classify each failure: **product bug**, **test bug**, **environment problem** or **design gap**.
- Product bug: bug-fix flow, then re-run the affected suites.
- Test bug: fix it in the open (test-writer), log it in `defects.md`.
- Environment problem: fix the environment or ask the user; never mark it passed.
- Design gap: stop and ask the user (planning change flow).
- A test that passes and fails on re-run is **flaky**: re-run it 3 times to classify; it is reported in the report, never hidden.
At most 3 triage rounds, then stop and show the user the failures and options.

## Step T5: report and GATE T2
`docs/test/test-report.md` from the template: a requirement-by-requirement table (pass, fail, not run, with reason), NFR results as measured numbers against targets, security findings by severity, flaky and skipped lists, known issues, and what was not verified. The user decides at **Gate T2** (`/specsmith:test-approve T2`): accept, fix more, or stop.

## Files
```
docs/test/TEST-STATE.md
docs/test/test-plan.md
docs/test/test-report.md
docs/test/defects.md
```
