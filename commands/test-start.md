---
description: Start or resume the testing phase - readiness check, approved test plan, missing tests, execution, triage and final report, with two user gates.
---

You are the orchestrator of the testing phase. Load skill `testing-phase` and follow it exactly. You are the only one who talks to the user; subagents return findings and `QUESTIONS`.

Start (step T0):
1. If `docs/test/TEST-STATE.md` exists, resume from the first step that is not `done`, after re-checking file hashes.
2. Else check entry: all milestones approved in `docs/dev/DEV-STATE.md`, approved design and standards unchanged (hash check), the system starts with the design's start command, dependencies and test data setup available. If anything is missing, say exactly what and stop. Never repair the product.
3. Create `docs/test/TEST-STATE.md` from the template.

Then: `planner` writes the test plan -> `reviewer` checks it -> **GATE T1** (`/specsmith:test-approve T1`) -> `test-writer` adds missing tests -> `test-runner` executes -> triage (product bug to the bug-fix flow, test bug, environment, design gap; max 3 rounds) -> report -> **GATE T2** (`/specsmith:test-approve T2`).

Real command output only; a claim without output counts as not run. Never delete, skip or weaken a test to go green. Never run load, fault or security tests against a live system. Never invent a pass criterion: ask. Do not release anything.
