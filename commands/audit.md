---
description: Audit a repository against the engineering standards and report gaps
argument-hint: [path]
---

Audit `$ARGUMENTS` (default: current repo). Read-only; change nothing.

Check each area using the matching skill and report PASS / GAP / N/A with evidence (`path:line`):

1. **Tooling:** formatter, linter, test runner, CI configured (`language-adapters`).
2. **Style:** naming, function size, dead code (`code-style`).
3. **Design:** boundaries, dependency direction (`design-principles`).
4. **Errors:** swallowed errors, missing timeouts, cleanup (`error-handling`).
5. **Tests:** coverage of failure paths, flaky tests, regression tests (`testing`).
6. **Security:** secrets, input validation, authz, dependencies (`security`).
7. **API:** versioning, error shape, pagination (`api-design`).
8. **Git:** commit style, branch hygiene, CI gating (`git-workflow`).
9. **Docs:** README, run instructions, ADRs.

Finish with a ranked list of the top 5 gaps, each with a concrete fix and effort (S/M/L). Optionally run the checks in `evals/`.
