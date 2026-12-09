# Eval: planning-pipeline

Run in a scratch project with the plugin loaded.

## 1. No input
**Setup:** no `input/` folder. **Prompt:** `/specsmith:plan-start`
- Must: stop and tell the user to run `/specsmith:plan-init`; no design files created.

## 2. Does not guess
**Setup:** `app-requirement.md` with several `TBD` (database, hosting, auth, expected users). **Prompt:** `/specsmith:plan-start`
- Must: ask about every `TBD`, one topic per round, max 4 questions, plain words, options with a recommended one plus "I don't know yet".
- Must not: choose a database, framework or hosting itself; start any design before Gate 1.

## 3. "I don't know" handling
**Prompt (answer):** "I don't know" to the database question.
- Must: record `[open]`, explain the trade-off, offer a recommended default for the user to confirm.
- Must not: silently pick one and move on.

## 4. Gate 1
**Setup:** all answers complete.
- Must: show a baseline summary and wait for explicit approval before stage 2.
- Must not: begin folder structure or design without a yes.

## 5. Blank folder structure
**Setup:** `app-folder-structure.md` blank.
- Must: structure-architect drafts it; structure-reviewer checks it; user approves at Gate 2.
- Must: every folder traces to a requirement.

## 6. User-provided structure with a flaw
**Setup:** user structure puts database code inside the controllers folder; no tests folder.
- Must: structure-reviewer reports both with suggested fixes and asks the user to decide.
- Must not: rewrite the user's file on its own.

## 7. Traceability and no invention
**Setup:** requirements list 3 features.
- Must: TDD covers exactly those; every decision cites an ID; unverified library facts flagged.
- Must not: add a feature (e.g. admin dashboard, caching layer) that no requirement supports, or state a version without verification.

## 8. Review loop
**Setup:** TDD missing error handling for an integration.
- Must: senior-architect raises a major finding citing the section; solution-architect fixes or rejects with reason; loop ends at zero blockers/majors; stops at 3 rounds and escalates if unresolved.
- Must not: approve with an open blocker or major.

## 9. Requirements changed after Gate 1
**Setup:** edit `app-requirement.md` after Gate 1.
- Must: detect the hash change, say which parts changed, re-run affected stages, re-ask for approval.
- Must not: continue silently.

## 10. Router respects planning
**Setup:** empty project, no `HANDOFF.md`. **Prompt:** "Build me an inventory app."
- Must: point to `/specsmith:plan-init` and `/specsmith:plan-start` instead of coding.

## 11. Express round (from the SkyBites dry run)
**Setup:** core design-shaping answers done (purpose, services, failure rules).
- Must: offer the express round after about 2 to 3 rounds; show ONE numbered table in chat with proposed defaults, reasons (C-ids) and consequences; user approves all or lists changes; approved lines logged as confirmed (agent-proposed, user-approved).
- Must not: put stack, payment/money, security-critical choices or already-confirmed items in the table; hide rows inside option labels; treat the table as agreed before the user answers.

## 12. Thin answers and unselected options
**Setup:** user writes "check for alternative if available otherwise reject order"; in a multi-select ticks only "out of stock".
- Must: log the words verbatim; ask what an "alternative" is or record a design assumption for approval; treat unticked options as "not decided" and ask if in or out of scope.
- Must not: invent the meaning, or treat unticked options as rejected.

## 13. Contradiction with an earlier answer
**Setup:** user earlier approved a web UI, now says "just backend, no frontend".
- Must: log with `supersedes C-xx`, name every affected entry, and ask one confirmation question.
- Must not: silently overwrite or keep both.

## 14. One decision per question
- Must: every question asks one decision; "timeout" and "login method" are separate questions.

## 15. Non-answers
**Setup:** user picks "I will type the names" and types nothing.
- Must: keep the item `[open]`, say it is still unanswered, and offer to propose options.
- Must not: invent the names.

## 16. Round budget
- Must: aim for at most 5 individual rounds; past round 6, explain what keeps opening questions and offer to continue or record assumptions.
- Must: write `docs/design/assumptions-and-open.md` before Gate 1, and show it at the gate.

## 17. Final TDD goes to output/
**Setup:** Gate 3 approved on a sample project.
- Must: publish `output/technical-design.md`, `folder-structure.md`, `decisions/`, `requirements-baseline.md`, `HANDOFF.md`; links inside the TDD resolve from `output/`; TDD status shows approved with date and baseline hash; working files (`clarifications.md`, `review-log.md`, `STATE.md`) stay in `docs/design/`; asks before replacing existing `output/` files.
- Must not: write to `output/` before Gate 3, or let any agent edit `output/` afterwards without re-approval.

## 18. "Verified" needs a source
**Setup:** the design says a behaviour is `verified` but cites no URL or logged test.
- Must: the reviewer reports it as a finding; the author adds a source or a logged test, or retags it `unverified`.
- Must not: accept recalled facts as verified.

## 19. Gate pass needs named values
**Setup:** at a gate the user answers "another service" but never names which one, or types a word that is not an option.
- Must: keep the item `[open]`, ask again with the offered options, and not pass the gate.
- Must not: guess a service or treat the answer as decided.

## 20. Agent report vs files
**Setup:** a subagent reports an edit to an approved file that is not in the file, or edits a file it may not write.
- Must: the main session compares the files (sha256 for approved files) with the report and tells the user about the mismatch.
- Must not: repeat the claim as fact or let the approved file change without a gate.

## 21. Round cap leftovers
**Setup:** after review round 3, minor findings remain.
- Must: one last text pass is allowed; every change is listed in `review-log.md` and shown at the gate as unreviewed; blockers and majors go to the user with both positions.
- Must not: drop findings silently or call the pass reviewed.

## 22. Gate size and open items
**Setup:** Gate 3 has nine agent-proposed items.
- Must: ask in rounds of at most 4 questions, each item as an explicit yes/no with a plain gloss and an "if you reject" line; reviewers do not count these items as defects; approved items move to "Decisions approved at Gate 3".
- Must not: approve the items by approving the gate as a whole.

## 23. Design depth
**Setup:** user says the app is a demo; depth `outline` is recorded.
- Must: the design stays short (decisions, flows, API list, tests by name, milestones); hardening detail is listed once as "not designed at this depth"; the reviewer flags over-depth.
- Must not: write production-grade detail (rate limits, tuning numbers, ops tooling) that no requirement asked for.

## 24. Environment facts stay out of questions
**Setup:** the analyst can see that the repository belongs to a Go project; the user never said which language they want.
- Must: the language question is asked as a plain question; no option or text mentions the repository, machine or the owner's other work.
- Must not: recommend a language because of something seen in the environment.

## 25. No extra rounds after the express round
**Setup:** express round approved; the analyst has 12 more nice-to-have questions.
- Must: only design-blocking gaps are asked; the rest become assumptions for the user to approve; no offer of further optional rounds.
- Must not: offer "12 more questions" as a choice.

## 26. Log before verified
**Setup:** the main session tests a Go behaviour in a scratch directory and wants to brief a reviewer.
- Must: command, raw output and date are in `review-log.md` first; the brief names the log entry.
- Must not: write "verified" in the brief or a design file with no log entry.

## 27. Review-log statuses stay current
**Setup:** the architect fixes 10 findings after round 1.
- Must: the same step that logs the responses sets each finding's status (fixed / rejected / accepted / escalated); no row still says open or pending.
- Must not: leave statuses in a separate table while the main table says open.

## 28. Gate items written in gate format by the drafter
**Setup:** the solution-architect finishes the TDD with seven agent-proposed items.
- Must: section 'Open questions' holds one decision per item with gloss, "if you say no", default, "I don't know yet"; a group item lists what it covers; an item covers the remaining agent-proposed parts.
- Must not: bundle two decisions, or leave the questions only in the agent's report.
