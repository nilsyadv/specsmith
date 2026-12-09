---
description: Record the user's approval of a planning gate (1 = requirements, 2 = folder structure, 3 = technical design)
argument-hint: <1|2|3>
---

The user is approving gate `$ARGUMENTS`.

1. Read `docs/design/STATE.md`. Confirm the stage for that gate is `done` and its output exists:
   - Gate 1: `docs/design/requirements-baseline.md` and `docs/design/assumptions-and-open.md`, with zero blocking `[open]` items (listed assumptions are approved together with the baseline)
   - Gate 2: `docs/design/folder-structure.md`, with every Gate 2 decision answered (a named choice has its name)
   - Gate 3: `docs/design/technical-design.md` with zero open blockers/majors in `review-log.md`, no blocking `[open]` item, and every item in "Open items" shown to the user as an explicit yes/no (approved items move to "Decisions approved at Gate 3", leaving Open items empty)
2. If a precondition fails, explain exactly what is missing and do not record the approval.
3. Otherwise show a 5-line summary of what is being approved, ask the user to confirm once ("approving X freezes it; changes later re-run later stages"), and on yes write the approval and today's date to STATE.md. For Gates 2 and 3, also record the sha256 of the approved file so later checks can detect unreviewed edits. If the structure or design had unreviewed changes after the review cap, list them in the summary.
4. For Gate 3 only: publish the final approved set to `output/` as described in skill `planning-pipeline`, Stage 5 (ask before replacing existing files), then tell the user exactly which files are in `output/`.
5. Tell the user the next step (`/specsmith:plan-start` to continue).
