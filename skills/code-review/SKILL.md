---
name: code-review
description: Review checklist and severity labels for reviewing a diff, PR or file - correctness first, then risk, then maintainability, then style. Use when asked to review code or before declaring work done.
---

# Code review

## Order of attention
1. **Correctness.** Does it do what was asked? Edge cases, off-by-one, null/empty, error paths, concurrency.
2. **Security.** Input validation, authz, secrets, injection (see `security`).
3. **Risk.** Data loss, migrations, breaking APIs, performance cliffs, rollback path.
4. **Tests.** Meaningful coverage of behavior and failures; regression test for fixes (see `testing`).
5. **Design.** Fit with architecture, boundaries, naming, duplication (see `design-principles`).
6. **Style.** Only what tools cannot catch (see `code-style`). Skip formatter nits.

## Severity labels
- `blocker`: wrong, unsafe or breaking. Must fix.
- `major`: likely bug or serious maintainability issue. Should fix.
- `minor`: improvement worth doing.
- `nit`: optional polish.
- `question`: needs clarification.

## Output format (one line per finding)
`path:line: <severity>: <problem>. <suggested fix>.`

## Rules
- Be specific and actionable; cite the line and propose a fix.
- No praise padding, no restating the diff.
- Verify claims by reading the code; do not guess.
- Flag what you could not verify.
- Say "no findings" when clean.

## Checklist
- [ ] Read the full diff and related context
- [ ] Ran or reasoned through the tests
- [ ] Checked error paths and boundaries
- [ ] Checked security and breaking-change risk
