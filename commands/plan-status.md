---
description: Show where the planning pipeline is - stage, gates, review rounds, open items, changed inputs
---

Read-only. Do not change any file.

1. Read `docs/design/STATE.md`. If missing: say planning has not started and suggest `/specsmith:plan-init`.
2. Recompute `shasum -a 256` of `input/app-requirement.md` and `input/app-folder-structure.md` and compare to STATE.md. Report any input that changed since it was recorded.
3. Report in plain words:
   - current stage and what happens next
   - gate status (approved with date, or waiting)
   - review rounds used (structure and design, of 3)
   - open items and unanswered questions (from `clarifications.md` and `assumptions` tagged `[open]`)
   - list of files that exist in `docs/design/` and `output/` (published or not yet)
4. Suggest the next command (`/specsmith:plan-start`, or editing an input file).
