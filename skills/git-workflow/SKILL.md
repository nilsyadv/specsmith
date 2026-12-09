---
name: git-workflow
description: Git standards - branch naming, small commits, Conventional Commits, PR size and description, review etiquette. Use when committing, branching or opening a PR.
---

# Git workflow

## Branches
- `type/short-description`: `feat/login-rate-limit`, `fix/null-user-crash`.
- Branch from the default branch; keep branches short-lived; rebase or merge to stay current.
- Never commit directly to the default branch in team projects.

## Commits
Conventional Commits:
```
type(scope): imperative summary, <= 72 chars

Why this change (body, wrapped at ~72). Mention root cause for fixes.

Refs: #123
```
Types: `feat`, `fix`, `docs`, `refactor`, `test`, `perf`, `build`, `ci`, `chore`.
- One logical change per commit; each commit builds and passes tests.
- Breaking change: `feat!:` or `BREAKING CHANGE:` footer.
- Never commit secrets, build artifacts, large binaries or unrelated edits.

## Safety
- No force-push to shared branches. `--force-with-lease` only on your own branch.
- No history rewrite of pushed shared work.
- Commit or push only when the user asks.

## Pull requests
- Small (ideally < 400 changed lines), single purpose.
- Description: what, why, how tested, risks, rollback, screenshots if UI.
- Link the issue. Self-review the diff before requesting review.
- Keep CI green; do not merge with failing checks.

## Review etiquette
- Review the code, not the person. Ask questions, propose alternatives.
- Label comments: `blocker`, `suggestion`, `nit`, `question`.
- Respond to every comment; resolve only when addressed.
