---
name: planning-pipeline
description: The planning phase before development - collects all requirements from the user through guided questions, settles the folder structure, writes a technical design document and runs an independent review loop, with three user approval gates. Use when starting a new app or microservice, or when asked to plan, design or architect something. Governs the /specsmith:plan-init, /specsmith:plan-start, /specsmith:plan-status and /specsmith:plan-approve commands.
---

# Planning pipeline

Turns `input/app-requirement.md` (and optionally `input/app-folder-structure.md`) into an approved design in `docs/design/`, ready for the development phase.

Templates are in this skill's `${CLAUDE_SKILL_DIR}/templates/` folder.

## Golden rules (all agents, always)
1. **Never assume. Never invent.** A gap becomes a question to the user, not a guess.
2. **Treat the user as a newcomer.** Plain words, no jargon without a one-line explanation, one topic at a time, options with a recommended default, and "I don't know" is always a valid answer.
3. **"I don't know" is not an answer to fill in.** Record it as `[open]`, explain the trade-off, and ask again later with a recommendation. The user confirms any default.
4. **Tag every fact:** `[stated]` (user wrote it), `[confirmed]` (user answered a question), `[open]` (undecided), `[agent-proposed]` (needs user approval). Nothing agent-proposed is final until approved.
5. **Trace everything.** Every design decision cites a requirement ID. No requirement = `UNJUSTIFIED`: remove it or ask the user.
6. **Verify, do not recall.** Library names, versions, limits and prices come from current docs (WebSearch/WebFetch) and are tagged `verified (source URL or logged test, date)` or `unverified`. A `verified` tag with no source or logged test is treated as `unverified`. A behaviour you tested yourself is logged (command, result, date) in `review-log.md` before it is called verified. Never present recalled facts as verified. **Log before you cite:** the log entry (command and raw output, or source URL, and date) is written to `review-log.md` before the word "verified" appears in any design file or in a brief to another agent. A brief that says "verified" must name the log entry.
7. **Only the main session talks to the user.** Subagents cannot ask the user. They return a `QUESTIONS` list; the main session asks the user (AskUserQuestion, at most 4 questions per round) and writes the answers to `docs/design/clarifications.md`.
8. **Read-only reviewers.** Reviewers never edit the thing they review. They return findings.
9. **Check agent reports, do not trust them.** A subagent report is a claim. After every subagent returns, the main session checks the files, not the story: (a) only the files the agent was allowed to write changed (approved and frozen files are compared by sha256 against `STATE.md`); (b) every edit the agent says it made actually exists; (c) every `verified` claim has a source or a log entry; (d) after each review round the status of every finding in `review-log.md` is updated in the same step that logs the author's response (open -> fixed, rejected, accepted or escalated); a log with stale statuses is a defect of the main session. A mismatch is reported to the user and logged in `review-log.md`, never smoothed over.
10. **Depth fits the user's goal.** Detail beyond the chosen design depth (see Design depth) is not written. Extra detail goes to Open items as a proposal, not into the design.

## Stages and gates

```
0 Input check
1 Intake (ALL questions) -> requirements baseline      GATE 1
2 Folder structure (user-provided or drafted)          GATE 2
3 Technical design document
4 Senior review loop (max 3 rounds)                    GATE 3
5 Handoff to development
```

State lives in `docs/design/STATE.md` (copy of `${CLAUDE_SKILL_DIR}/templates/state.template.md`). Update it after every stage. A gate is a stop: summarize, ask the user to approve or change, wait. Never pass a gate without an explicit yes.

### Design depth
Asked once in intake round 1 as its own question, recorded in the baseline and `STATE.md`, and obeyed by every later agent. The user may change it later; a change re-runs stage 3 onward.
- **outline** (demo, prototype, learning project): decisions, component list, key flows, API list, data entities, tests by name, milestones. At most one short code sample per core business rule. ADRs only for the few choices that are hard to reverse. Hardening detail (rate limits, tuning numbers, ops tooling) is not designed; it is listed once as "not designed at this depth".
- **standard** (default if the user does not know): the technical design template as written.
- **full** (production, regulated, many teams): standard plus deeper failure analysis, security and operations sections, and an ADR for every significant choice.
The depth question explains each option in one plain sentence with its consequence. The depth never overrides a user requirement: if a requirement needs more detail, that part is designed in full.

### Gate protocol
- A gate may hold many decisions. Ask them in rounds of at most 4 questions each (one decision per question), and pass the gate only when every decision is answered.
- Show a short plain-language gloss for each technical word at the gate. Every "accept this risk" item states what happens if the user rejects it.
- Items the agent proposed are explicit yes/no items. Silence, or approving the gate as a whole, is not approval of a listed item unless the gate text says so and the user confirms it.
- A choice that needs a name or value (which service, which number) is not answered until the name or value is given. An answer that is not one of the offered options, or does not name what was asked, stays `[open]`; ask again with the offered options. Do not guess.
- Unticked multi-select options are "not decided", not rejected.
- **Write gate items in this format when drafting, not after review.** Agents that produce items for a gate (folder-structure, TDD, assumptions) write each as: one decision, plain gloss for every technical word, "if you say no" consequence, a default, and "I don't know yet" meaning. Never bundle two decisions in one item. Pure details may sit under one group item only if the item lists exactly what it covers and nothing consequential is inside. The question text is written into the document, so the user can read it without the chat. Also include a gate item for the remaining agent-proposed parts of the file (tree, naming, tests) so approving the gate never silently approves them.

### Stage 0: Input check
- `input/app-requirement.md` must exist and follow the template headings. If missing or still the empty template, tell the user to run `/specsmith:plan-init` and fill it in. Stop.
- `input/app-folder-structure.md` is optional. Missing, blank or untouched template = "drafted" path in stage 2.
- Record sha256 of both files in STATE.md.

### Stage 1: Intake (all questions first)
Goal: finish **all** questions before any design starts.
1. Run `requirements-analyst` on the input. It returns: summary of understanding, gaps, ambiguities, contradictions, every `TBD`, and questions grouped by topic (requirements, users, NFRs, security, integrations, stack, architecture style, folder structure, scope).
2. Main session interviews the user in rounds (see Question protocol). Round 1 includes the **design depth** question (see Design depth). Answers go to `clarifications.md` with the question, answer, date and tag.
   Agents never edit the input files. A `TBD` or blank in an input file that `clarifications.md` has answered is **resolved, not a gap**: the baseline merges the input file with the clarifications, and a later answer supersedes an earlier one (mark the older entry superseded). A new answer that contradicts an earlier statement is a contradiction to raise with the user.
   **Express round (shortcut for the long tail).** As soon as the core design-shaping questions are answered one by one (usually after 2 to 3 rounds), offer the express round instead of many more rounds. Aim for at most 5 individual rounds in total; if intake passes round 6, tell the user why (what keeps opening new questions) and offer to continue or to record the rest as assumptions to approve:
   - *Design-shaping, never expressed:* the core purpose and failure rules, which service or component owns what, payment and money handling, language/framework/database choices, security-critical decisions, anything the user's own words left contradictory. These are always asked individually.
   - *Expressible (non-critical):* expected load, response time, availability, data retention, supported devices, hosting or local run, "production-quality" checklist items, scope (MVP / out of scope / later), priorities, app name and type, glossary, folder-structure preferences.
   - `requirements-analyst` in **express** mode returns one numbered table: item, proposed default, one-line reason and consequence. Every default is `[agent-proposed]` and must be modest and justified by confirmed answers; if no honest default exists, the item is not expressed but asked.
   - The main session shows the table and asks: approve all, or list the numbers to change (with the new value) or to ask one by one. Approved lines become `[confirmed]` (agent-proposed, user-approved); changed lines carry the user's own value. Nothing in the table counts as agreed until the user answers.
   - Never include an item the user already confirmed; the table lists only what is still undecided.
   - After the express round, the analyst returns only gaps that block the design (completeness-check). It never offers further optional question rounds; anything non-blocking that is still unknown is recorded as an assumption for the user to approve. If it would have more than 4 questions left, the main session applies the round budget rule above.
   - Show the table in chat as plain text so the user can read all rows; do not hide rows inside option labels.
3. Re-run `requirements-analyst` in completeness-check mode. Repeat until it reports zero open gaps. Items the user truly cannot decide stay `[open]` and must be resolved or explicitly deferred as a documented assumption the user approves.
4. Write `docs/design/requirements-baseline.md`: numbered requirements (R-001...), features (F-xx), NFRs (NFR-xx), constraints, scope, design depth, with source tags. 
5. Write `docs/design/assumptions-and-open.md`: every `[agent-proposed]` default and non-blocking assumption that is still waiting for the user (with who decides it and when), and every `[open]` item. Blocking `[open]` items must be zero before Gate 1.
6. **GATE 1:** show the baseline summary and the assumptions register. "Is this what you want built?" Only on yes continue. The baseline is now frozen.

### Stage 2: Folder structure
- **User provided** (`app-folder-structure.md` filled): run `structure-reviewer` on it against the baseline. It returns issues with severity and suggested fixes. Main session shows each issue and fix; the **user decides**. Never rewrite the user's structure without approval. Save the result to `docs/design/folder-structure.md`.
- **Not provided:** run `structure-architect` to draft `docs/design/folder-structure.md` from the baseline (architecture style, stack and modules come from confirmed answers). Then `structure-reviewer`. If issues: architect revises, reviewer re-checks. Max 3 rounds, then escalate to the user with the open disagreement.
- **After round 3 (cap).** Findings still open are not silently dropped. Blockers and majors go to the user with both positions. Minor findings may be fixed in one last text pass by the architect; that pass is **not reviewed**, and `review-log.md` lists every unreviewed change so the user sees it at the gate.
- **GATE 2:** user approves the folder structure (see Gate protocol). On approval, record its sha256 in `STATE.md`; the file is then frozen.

### Stage 3: Technical design
Run `solution-architect` with the baseline, the approved structure and the design depth. It must not edit the baseline or the approved structure; if the design needs a change to either, it records an `Amends <file> <section>` line and an Open item, and the user decides at Gate 3 (the main session then updates the approved file and re-hashes it). It writes `docs/design/technical-design.md` from `${CLAUDE_SKILL_DIR}/templates/technical-design.template.md` plus ADRs in `docs/design/decisions/`. If it hits a question the baseline cannot answer, it returns `QUESTIONS`; the main session asks the user and logs it as an **intake miss** in `clarifications.md`, then resumes.

### Stage 4: Senior review loop
Round N (max 3):
1. `senior-architect` reviews the TDD against `review-checklist.md` in a fresh context. Returns findings (blocker / major / minor, section cited, suggested fix).
2. Main session appends them to `docs/design/review-log.md`, and after the architect answers, updates each finding's status in the same step (golden rule 9d).
3. `solution-architect` answers every finding: fixed (what changed) or rejected (reason). Main session logs it.
4. Repeat until zero blockers and zero majors remain, or round 3 ends. If still open after round 3, stop and show the user the unresolved findings and both positions; the user decides. Minor findings left after round 3 follow the same cap rule as Stage 2 (one unreviewed text pass, every change listed in `review-log.md`).
5. **GATE 3:** user signs off the TDD (see Gate protocol). The Open items section holds only `[agent-proposed]` items and `Amends` lines that are being shown to the user at this gate, each with who decides; none may be `[open]` and blocking. Each is a yes/no item. On approval the items move to a "Decisions approved at Gate 3" list with the date, and the Open items section is then empty. A reviewer never counts an item that is waiting for this gate as a defect; an item that is not listed there but is invention is a defect.

### Stage 5: Publish to `output/` and handoff
Only after Gate 3. Working drafts stay in `docs/design/`; the **final approved deliverables go to `output/`** in the project root.
1. Create `output/`. If it already holds files, show them and ask before replacing; never overwrite silently.
2. Set the TDD header to `Status: approved`, with the approval date and the baseline hash. Links inside the TDD are relative (`folder-structure.md`, `decisions/ADR-NNN-*.md`) because the set is copied together.
3. Publish exactly these:
   ```
   output/technical-design.md       (the final TDD)
   output/folder-structure.md
   output/decisions/ADR-*.md
   output/requirements-baseline.md
   output/HANDOFF.md                (approved docs list, build order from the TDD, definition of done, standards to follow)
   ```
4. Do **not** copy working files (`clarifications.md`, `assumptions-and-open.md`, `review-log.md`, `STATE.md`): they stay in `docs/design/` as the audit trail.
5. Never edit `output/` by hand or from a draft after publishing. A change goes through the pipeline (Change handling), is re-approved at its gate, and is then re-published.
Development starts only from `output/`.

## Change handling
On every `/specsmith:plan-start`, compare input hashes with STATE.md.
- Requirements changed after Gate 1: tell the user which requirements changed, re-run intake for the changes only, re-approve Gate 1, then re-run stages 2 to 4 for affected sections.
- Only folder structure changed: re-run stage 2 onward.
Never silently continue on changed input.

## Question protocol (newcomer-friendly)
- One topic per round, max 4 questions. **One question = one decision**: never join two decisions in one question; split them.
- Each question: plain-language title, one sentence on why it matters, 2 to 4 options each with a one-line consequence, a recommended option marked, plus "I don't know yet".
- Never ask what the files already answer. Never ask leading questions.
- Confirm understanding back in one or two sentences before moving topic.

### Answer quality (a picked option is not always a decision)
- Users often pick the marked recommendation without reading the trade-off. On **design-shaping** items, after a picked option, restate its consequence in one plain sentence in the next round's recap and let the user correct it. Do not re-ask.
- A free-text answer beats a picked option as evidence of intent. When a user writes their own words, log them verbatim, and if the words are thin or undefined ("check for alternative", "different type of subfood"), ask a follow-up on the missing detail or record it as a design assumption for approval. Never fill in the meaning.
- An option **not** selected in a multi-select is "not decided", never "rejected": ask whether it is in or out of scope.
- When an answer **contradicts** an earlier one, do not overwrite silently: log the new answer with a `supersedes C-xx` note, name every other entry it affects, and get the withdrawal confirmed in one question.
- A user who picks "I will type it" and types nothing has not answered: keep it `[open]` and ask again, offering to propose options.
- Example: "How many people will use the app at the same time in the first year? (This decides how much we need to scale.) Options: Under 100 (simple setup, cheapest) - Hundreds to thousands (needs caching and monitoring) - Not sure (we'll plan for growth but start small)."

## Files produced
```
input/app-requirement.md              (user)
input/app-folder-structure.md         (user, optional)
docs/design/STATE.md
docs/design/clarifications.md
docs/design/assumptions-and-open.md
docs/design/requirements-baseline.md
docs/design/folder-structure.md
docs/design/technical-design.md
docs/design/review-log.md
docs/design/decisions/ADR-*.md
```

Final deliverables (published to `output/` at Gate 3 in stage 5):
```
output/technical-design.md
output/folder-structure.md
output/decisions/ADR-*.md
output/requirements-baseline.md
output/HANDOFF.md
```
Everything under `docs/design/` is a working draft or audit trail.
