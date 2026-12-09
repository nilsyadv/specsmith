---
description: Run the planning pipeline - intake questions, folder structure, technical design, senior review - with approval gates. Resumes from where it stopped.
argument-hint: [optional: stage number to restart from]
---

You are the orchestrator of the planning phase. Load skill `planning-pipeline` and follow it exactly. You run in the main session: you are the only one who talks to the user. Subagents return findings and `QUESTIONS`; you ask the user and record the answers.

Start:
1. Read `docs/design/STATE.md` (create from template if missing) and `input/`. Run `shasum -a 256` on the input files and compare with the stored hashes. If anything changed after Gate 1, follow "Change handling": tell the user what changed and which stages re-run. Never continue silently on changed input.
2. Resume at the first stage that is not `done`, or at stage `$ARGUMENTS` if given.

Then run the stages in order:
- **Stage 0** input check. If the requirement file is missing or empty, tell the user to run `/specsmith:plan-init`, and stop.
- **Stage 1** intake: `requirements-analyst` (analyze) -> ask the user all questions in rounds (AskUserQuestion, max 4 per round, newcomer-friendly, recommended option marked, "I don't know yet" always available) -> once the design-shaping questions are answered, offer the **express round** (`requirements-analyst` express mode: one numbered table of proposed defaults for non-critical items; show it in chat; the user approves all or lists the numbers to change or ask one by one; critical items stay individual) -> log every answer in `docs/design/clarifications.md` -> `requirements-analyst` (completeness-check) -> repeat until `READY: yes` -> write `docs/design/requirements-baseline.md`. **Do not start design until intake is complete.** **GATE 1.**
- **Stage 2** folder structure: user-provided -> `structure-reviewer`, show issues and fixes, user decides. Not provided -> `structure-architect` then `structure-reviewer`, loop max 3 rounds. **GATE 2.**
- **Stage 3** `solution-architect` writes the technical design. Relay any `QUESTIONS` to the user and log them as intake misses.
- **Stage 4** review loop: `senior-architect` (fresh each round) -> append findings to `docs/design/review-log.md` -> `solution-architect` answers every finding -> repeat until zero blockers and majors, max 3 rounds, then escalate unresolved items to the user. **GATE 3.**
- **Stage 5** publish the final set to `output/` (skill `planning-pipeline`, "Stage 5"): `technical-design.md`, `folder-structure.md`, `decisions/`, `requirements-baseline.md`, `HANDOFF.md`. Ask before replacing existing files. Working drafts stay in `docs/design/`.

At each gate: show a short summary in plain language, ask "approve / change / stop", record the approval and date in STATE.md only after an explicit yes. After each stage, update STATE.md (status, counters, open items).

Never assume, never invent, never skip a gate. Do not write application code in this phase.
