# specsmith

Claude Code plugin: a gated planning pipeline plus language-agnostic engineering standards. Works for any language.

## Non-negotiable rules
1. Read existing code and conventions before changing anything. Match the project, do not impose a new style.
2. Smallest change that solves the problem. No unrelated refactors in the same change.
3. Never swallow errors. Add context, return or log once.
4. Validate all input at system boundaries. Never trust external data.
5. Never commit secrets, tokens or PII. Never log them.
6. Every bug fix ships with a regression test. Every feature ships with tests for happy path, edges and failures.
7. Run the project's formatter, linter and tests before calling work done. Report failures honestly.
8. Ask before destructive or hard-to-reverse actions (delete, force-push, drop table, mass rewrite).
9. Never assume or invent requirements. Unknown = ask the user, like they are new to this.
10. New app or large feature: plan first (`/specsmith:plan-init`, `/specsmith:plan-start`). Build only from an approved design.

## Where things live
- `.claude-plugin/` plugin manifest and marketplace.
- `skills/planning-pipeline/` stages, gates, question protocol, templates, review checklist.
- `skills/` standards by topic: code-style, design-principles, error-handling, testing (+ `cases/`), security, api-design, git-workflow, code-review, language-adapters, performance, database-design, scalability-reliability, observability, documentation, devops-deployment; index `quality-standards` (13 dimensions, reviewer scorecard). Phases: `development-pipeline/`, `testing-phase/`.
- `agents/` planning: requirements-analyst, structure-architect, structure-reviewer, solution-architect, senior-architect. Development: router, planner, researcher, builder, test-writer, reviewer, security-auditor. Testing: test-writer, test-runner.
- `commands/` `/specsmith:plan-init`, `/specsmith:plan-start`, `/specsmith:plan-status`, `/specsmith:plan-approve`, `/specsmith:dev-start`, `/specsmith:dev-status`, `/specsmith:dev-approve`, `/specsmith:test-start`, `/specsmith:test-status`, `/specsmith:test-approve`, `/specsmith:review`, `/specsmith:audit`, `/specsmith:new-project-setup`.
- `hooks/` hooks.json + scripts (session-start, pre-tool-use, frozen-guard, post-tool-use, stop).
- `rules/` short always-on rules (injected at session start).
- `evals/`, `playbooks/`, `memory/MEMORY.md`.
- `.claude/settings.json` permissions for working on this repo (not shipped in the plugin).

## Flow
Planning: input -> intake (all questions) -> Gate 1 -> folder structure -> Gate 2 -> technical design -> senior review loop (max 3) -> Gate 3 -> publish final set to `output/` (TDD, folder structure, ADRs, baseline, HANDOFF).
Development (`/specsmith:dev-start`): standards setup once, then per milestone: brief -> test-writer (tests first) -> builder -> unit run -> reviewer with quality scorecard (+ security-auditor when risky) -> fix loop (max 3) -> user gate (`/specsmith:dev-approve`).
Testing (`/specsmith:test-start`): readiness -> test plan (Gate T1) -> missing tests -> test-runner -> triage -> report (Gate T2).
Router sends one-off requests to the right agent or flow.

## Commands
- Try the plugin from this folder in another project: `./run.sh`
- Plan: `/specsmith:plan-init`, `/specsmith:plan-start`, `/specsmith:plan-status`, `/specsmith:plan-approve <1|2|3>`
- Development: `/specsmith:dev-start`, `/specsmith:dev-status`, `/specsmith:dev-approve <milestone>`. Testing: `/specsmith:test-start`, `/specsmith:test-status`, `/specsmith:test-approve <T1|T2>`.
- Audit a repo: `/specsmith:audit`. Review a diff: `/specsmith:review`.
