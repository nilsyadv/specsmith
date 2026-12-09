---
description: Record the user's approval of a testing gate (T1 = test plan, T2 = final test report)
argument-hint: <T1|T2>
---

The user is approving testing gate `$ARGUMENTS`.

1. Read `docs/test/TEST-STATE.md`. Confirm the step for that gate is `done` and its file exists:
   - T1: `docs/test/test-plan.md` covering every requirement, criterion, failure case and NFR, with pass criteria taken from the baseline and no invented thresholds.
   - T2: `docs/test/test-report.md` with real evidence for every result, NFR numbers measured against targets, flaky and skipped lists, known issues and "not verified" items. Open product bugs or design gaps must be listed, and the user must have seen them.
2. If a precondition fails, explain exactly what is missing and do not record the approval.
3. Otherwise show a 5-line summary, ask the user to confirm once ("approving T1 freezes the plan; approving T2 accepts the results and known issues"), and on yes write the approval and today's date to `TEST-STATE.md`. For T1 also record the plan's sha256.
4. Approving T2 does not release anything. Tell the user the next step.
