---
description: Show where the testing phase is - step, gates, triage rounds, flaky and skipped tests, open defects
---

Read-only. Do not change any file.

1. Read `docs/test/TEST-STATE.md`. If missing: say the testing phase has not started and suggest `/specsmith:test-start`.
2. Recompute `shasum -a 256` of the fingerprinted files and report any that changed.
3. Report in plain words: current step, gate status (approved with date, or waiting), triage rounds used (of 3), open defects from `docs/test/defects.md`, flaky and skipped tests from the latest report, and what happens next.
4. Suggest the next command (`/specsmith:test-start`, or `/specsmith:test-approve <T1|T2>` when a gate is waiting).
