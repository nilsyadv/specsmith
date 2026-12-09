---
name: development-pipeline
description: The development phase after planning - sets project coding standards once, then builds one approved milestone at a time with tests written first by a separate agent, a unit run, an independent review, a quality scorecard and a user gate per milestone. Also covers existing code, bug fixes, refactors, git flow, dependencies and resuming. Use when building from an approved design or changing an existing codebase. Governs /specsmith:dev-start, /specsmith:dev-status and /specsmith:dev-approve.
---

# Development pipeline

Builds the product from the approved planning output (`output/`), one milestone at a time. It follows the golden rules of `planning-pipeline` (never assume or invent, newcomer-friendly questions, only the main session talks to the user, tags, verify do not recall, check agent reports, read-only reviewers). Templates are in `${CLAUDE_SKILL_DIR}/templates/`.

```
dev-start check -> standards setup (once) -> per milestone:
  brief -> tests first -> build -> unit run -> review + scorecard -> fix loop (max 3) -> MILESTONE GATE
```

State lives in `docs/dev/DEV-STATE.md`. Update it after every step. Nothing is committed unless the user asks.

## Hard rules
1. Build only from an approved design (`output/HANDOFF.md`). No handoff: use adopt mode (below) or send the user to `/specsmith:plan-init`.
2. System style and internal structure come from the approved design. Never re-decide architecture, API or data model here. If the design is wrong, unclear or missing something, **stop and ask**; a design change goes through the planning change flow, never a quiet edit.
3. Tests are written before code by the `test-writer`, from the design and acceptance criteria, without reading the implementation. The builder makes them pass and **may not edit, skip or weaken them**. A test that looks wrong becomes a change request to the test-writer, logged in `DEV-STATE.md`.
4. One milestone at a time. The user approves each at its gate before the next starts.
5. Failure loop: auto-fix up to 3 rounds, then stop and show the user the failing output and both positions.
6. Report real output, never summaries of output. A claim with no command output counts as not done.
7. Check agent reports against files (golden rule 9): sha256 of test files and frozen files before and after the builder; every claimed edit must exist; only allowed files changed.
8. Hard stops (ask first): deleting data or files, dropping tables, force-push, changing a public API, adding a dependency, touching secrets, CI or production config.

## Step D0: start check (`/specsmith:dev-start`)
1. If `docs/dev/DEV-STATE.md` exists: resume (see Resuming).
2. Else if `output/HANDOFF.md` exists: planned path. Verify the approved files still match the hashes in `docs/design/STATE.md`; on a mismatch stop and show it. Read the milestone list and definition of done from the TDD (section 13) and `HANDOFF.md`.
3. Else if the folder holds code: **adopt mode** (below).
4. Else: tell the user to run `/specsmith:plan-init`, and stop.
5. Create `docs/dev/DEV-STATE.md` from `${CLAUDE_SKILL_DIR}/templates/dev-state.template.md` and `docs/dev/frozen.txt` listing the approved files (`output/**`).

## Step D1: standards setup (once, before milestone 1)
Writes `docs/dev/standards.md` from `${CLAUDE_SKILL_DIR}/templates/standards.template.md`, frozen with a sha256 at the user's approval. Builder, test-writer and reviewer read it.
- **Read, do not re-ask:** system style, internal structure, stack, folder structure, security approach and API rules from the approved design.
- **Ask only what is unsettled**, one decision per question, plain words, a recommended option, "I don't know yet" (max 4 per round):
  - Code paradigm: object-oriented, functional or mixed. Suggest by language: Go = small interfaces and composition; Java or C# = object-oriented with dependency injection; TypeScript or Python = pure functions for business rules, objects at the edges.
  - Patterns the design leaves open (repository, dependency injection, factory, events).
  - Conventions with no project answer: error handling and error types, logging format, function and file size limits, comment rules, test naming and structure, commit message style, formatter, linter and test commands.
- Principles written in: DRY with the rule of three, KISS, YAGNI, composition over inheritance, business logic free of frameworks, no premature optimisation.
- The language adapter (`${CLAUDE_PLUGIN_ROOT}/skills/language-adapters/`) gives naming and idioms. **Existing code conventions win**; the user's choices beat plugin defaults; a conflict is shown to the user, not resolved silently.
- Quality dimensions (skill `quality-standards`): record which of the 13 apply and which are `n/a` with a reason.
- Several languages: a table of path or module -> language -> adapter -> formatter, linter and test commands. A language with no adapter: the `researcher` drafts `skills/language-adapters/<lang>.md` from the official style guide (source and date cited, from `_template.md`), the user approves, and until then the project's existing conventions plus the generic rules apply.
- Enforcement: linter config, the import-direction check from the approved folder structure, a reviewer checklist built from the file.

## Per-milestone loop
**1. Brief.** `planner` turns the milestone into: files (only paths in the approved folder structure), requirement IDs, acceptance criteria, risks, which quality dimensions apply, whether the `security-auditor` is required (triggers below). Show the user a short brief.
**Branch.** Offer a branch named `<type>/<milestone-id>-<short-slug>`; create it only on the user's yes.
**2. Tests first.** `test-writer` writes failing tests for every acceptance criterion and failure case, at all levels the milestone needs (unit, integration, API, edge, concurrency, failure and recovery; see skill `testing`). It returns a requirement-to-test map and evidence that each test fails for the right reason (run output). The main session records sha256 of the test files in `DEV-STATE.md` and adds them to `docs/dev/frozen.txt`.
**3. Build.** `builder` implements the smallest change that makes the tests pass, following `standards.md` and the applicable skills. Dependencies follow the dependency rules.
**4. Unit run.** Run the formatter, linter and unit tests; integration and API tests run when their dependencies are available. Report real output and **ran / skipped / why**; a skipped test is never reported as passed. Compare test-file hashes.
**5. Review.** A fresh `reviewer` returns findings and the **quality scorecard** (skill `quality-standards`). `security-auditor` as well when required.
**6. Fix loop.** Builder fixes findings and failures; repeat 4 and 5. At most 3 rounds, then stop and show the user.
**7. Milestone gate.** Fill `${CLAUDE_SKILL_DIR}/templates/milestone-report.template.md` and show it. The user approves (`/specsmith:dev-approve <milestone>`), asks for changes, or stops. On approval record the date in `DEV-STATE.md` and add the approved tests to the frozen list. Commit only if the user asks.

### Definition of done (every milestone)
1. Tests were written first and shown failing, then passing.
2. All unit tests pass; formatter and linter are clean (real output shown).
3. No test was weakened (hash check against the test-writer's files).
4. Every acceptance criterion maps to a test; gaps are listed.
5. Reviewer has no open blocker or major; security-auditor too when required.
6. Code follows `standards.md`; no TODOs, debug code or secrets.
7. Docs for the milestone are updated (below).
8. `DEV-STATE.md` is current and a diff summary is shown.
9. The quality scorecard has no open blocker or major.

### Security-auditor triggers
A milestone that touches authentication, outside input, secrets, cryptography, personal data, a new dependency or network exposure, and always the last milestone.

### Performance
The baseline's NFR targets are mapped to milestones. Check what the tests can show; targets that were not measured are listed as "not verified (reason)", never silently skipped. No optimising without a measured need.

### Documentation
Each milestone updates only the documentation the approved design and folder structure name (README section, API description if the design has one, doc comments per `standards.md`). No new doc folders are invented. The reviewer checks it.

### Dependencies
The builder never adds one silently. A proposal states: name, purpose, standard-library or existing alternative, licence, latest version verified from the registry or docs (source, date), maintenance state, and the result of the language's vulnerability check (for example `govulncheck`, `npm audit`, `pip-audit`). The user approves; the decision goes to `docs/dev/dependencies.md` (template). A dependency already approved and verified in the design needs no new approval, but its version is re-verified. Pin versions.

### Git flow
Branch per milestone on the user's yes; commits only on request, message style from `standards.md` (default Conventional Commits unless the project uses another); pull requests only on request; never force-push or commit straight to the main branch. Follows skill `git-workflow`.

## Light flows (no full plan)
- **Bug fix:** `researcher` reproduces and finds the cause; `test-writer` writes the failing regression test; `builder` fixes; unit run; `reviewer`; user approves. Follows `playbooks/bug-fix.md`.
- **Refactor:** no behaviour change. Tests pass before and after; characterization tests first where tests are missing; one kind of refactor per change.
- **Escalate** to the planned path if the change touches more than one component, changes a public API, or needs a design decision.

## Adopt mode (existing code, no handoff)
1. `researcher` maps the conventions (naming, layout, errors, tests, tooling) into a draft `standards.md`; the user confirms it. Existing conventions win.
2. Before changing code that has no tests, `test-writer` adds characterization tests (they record current behaviour); the user sees them first.
3. A large feature goes through planning for that feature only, then this pipeline.

## Resuming
`DEV-STATE.md` records the milestone, the current step (brief, tests, build, unit run, review, fix round n, gate), round counters, sha256 of test and frozen files, files touched and open questions. `dev-start` reads it, re-checks the hashes, reports any drift (files changed outside the flow), and continues from the recorded step. It never restarts silently; unexplained drift is shown to the user and waits.

## Not in this phase
Whole-system end-to-end, load and security testing belong to the testing phase (skill `testing-phase`). Pipeline and deployment building is out of scope beyond the deployability checks of `devops-deployment`; such files are created only when the approved design lists them.
