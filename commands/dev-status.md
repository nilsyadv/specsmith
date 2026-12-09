---
description: Show where the development phase is - milestone, step, fix rounds, gates, drift in locked files, open questions
---

Read-only. Do not change any file.

1. Read `docs/dev/DEV-STATE.md`. If missing: say development has not started and suggest `/specsmith:dev-start`.
2. Recompute `shasum -a 256` of every file listed in the fingerprints table and in `docs/dev/frozen.txt`, and report any file that changed since it was recorded.
3. Report in plain words: current milestone and step, fix rounds used (of 3), milestones approved with date, pending test change requests, open questions, and what happens next.
4. Suggest the next command (`/specsmith:dev-start`, or `/specsmith:dev-approve <milestone>` when a gate is waiting).
