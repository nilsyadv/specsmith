---
description: Record the user's approval of a development milestone gate
argument-hint: <milestone id>
---

The user is approving milestone `$ARGUMENTS`.

1. Read `docs/dev/DEV-STATE.md`. Confirm the milestone is at step `gate` and a milestone report exists. If not, explain what is missing and do not record anything.
2. Check the definition of done in skill `development-pipeline`: tests written first and shown failing then passing; unit tests, formatter and linter clean with real output; test-file hashes unchanged; acceptance criteria mapped to tests with gaps listed; reviewer and, when required, security-auditor have no open blocker or major; quality scorecard has no open blocker or major; docs updated. If any item fails, list it and do not record the approval.
3. Otherwise show a 5-line summary of what is being approved, ask the user to confirm once ("approving freezes these tests; later changes need a change request"), and on yes write the approval and today's date to `DEV-STATE.md`, set the milestone to `done`, and add the approved test files to `docs/dev/frozen.txt`.
4. Do not commit. Offer to commit or open a pull request only if the user wants it.
5. Tell the user the next step (`/specsmith:dev-start` for the next milestone, or `/specsmith:test-start` after the last one).
