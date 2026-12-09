# specsmith

A Claude Code plugin that makes Claude plan before it builds, and build and test against that plan. Works for any language. Version 0.3.1.

## What it is
Claude is fast at writing code and bad at admitting what it does not know. specsmith adds a process around it:

- **It asks, it does not guess.** Every gap in your idea becomes a plain-language question. "I don't know" is a valid answer and is recorded as open, not filled in.
- **It works in gated stages.** You approve each stage (requirements, folder structure, design, then each milestone and the test plan) before the next one starts. Approved files are frozen and fingerprinted (sha256).
- **Separate agents check each other.** One agent writes, another reviews in a fresh context. The main session checks agent reports against the real files instead of trusting them.
- **Evidence over memory.** A fact such as a library version or a behaviour is called "verified" only with a source URL or a logged test.

Four parts:

1. **Planning pipeline.** Intake questions, requirements baseline, folder structure, technical design, up to three independent architect review rounds, and three gates. Final approved files go to `output/`.
2. **Development pipeline.** One milestone at a time: project standards set once, tests written first by a separate agent, build, unit run with real output, independent review with a 13-dimension quality scorecard, a fix loop (max 3), and a gate per milestone.
3. **Testing phase.** Test plan (gate T1), missing tests written, a read-only runner executes them, failures are triaged, final report (gate T2).
4. **Engineering standards.** Language-agnostic rules for style, design, errors, testing, security, API, git, review, performance, database, reliability, observability, documentation and deployment, applied by the agents and hooks.

## Who it is for
Anyone who wants Claude to build an app or a large feature in a controlled way, including people who are new to software design. Not needed for a one-line fix: the `router` agent sends small requests to the right agent without the full pipeline.

## Install
Try it from this folder without installing (run from the project you want to build):
```bash
cd /path/to/your-project
/path/to/agent-skill/run.sh
```
Or install from a local marketplace inside Claude Code:
```
/plugin marketplace add /path/to/agent-skill
/plugin install specsmith@specsmith-marketplace
```
From a Git host after you publish it: `/plugin marketplace add <owner>/<repo>`.

Commands are namespaced: always type the `/specsmith:` prefix.

## How to use it

### 1. Plan
```
/specsmith:plan-init      creates input/app-requirement.md and input/app-folder-structure.md
                          fill in app-requirement.md (write TBD where unsure). The folder file is optional.
/specsmith:plan-start     runs the pipeline and asks you questions
/specsmith:plan-status    where am I?
/specsmith:plan-approve   record a gate approval: 1 requirements, 2 folder structure, 3 design
```
```
input/ -> Intake (all questions) -> GATE 1 -> Folder structure -> GATE 2
       -> Technical design -> Senior review (max 3 rounds) -> GATE 3 -> output/
```
What to expect:
- The first questions include **design depth**: `outline` (short, for demos or learning), `standard`, or `full`. Detail beyond the chosen depth is not written.
- Questions come in rounds of at most 4, one decision per question, with options, a recommendation and "I don't know yet". After the main questions an **express round** proposes defaults for the minor items in one table for you to approve or change.
- At each gate you answer explicit yes/no items. Approving a gate as a whole never approves a listed agent proposal by itself.
- Working drafts and the audit trail stay in `docs/design/` (`clarifications.md`, `assumptions-and-open.md`, `review-log.md`, `STATE.md`). After Gate 3 the final set is published to `output/`: `technical-design.md`, `folder-structure.md`, `decisions/ADR-*.md`, `requirements-baseline.md`, `HANDOFF.md`.

Details: `skills/planning-pipeline/SKILL.md`.

### 2. Develop
```
/specsmith:dev-start      standards setup once, then milestone by milestone (resumes from docs/dev/DEV-STATE.md)
/specsmith:dev-status     where am I? any drift in locked files?
/specsmith:dev-approve    approve a milestone gate
```
```
output/ -> standards setup -> [brief -> tests first -> build -> unit run -> review + scorecard -> fix (max 3) -> MILESTONE GATE] x n
```
The builder cannot edit or weaken the tests; it files a change request instead. A hook blocks edits to files listed in `docs/dev/frozen.txt`. The hook is a guardrail; the real control is the sha256 check by the main session. Nothing is committed unless you say so.

### 3. Test
```
/specsmith:test-start     readiness, test plan (T1), write missing tests, run, triage, report (T2)
/specsmith:test-status
/specsmith:test-approve   approve gate T1 or T2
```
Tests run only against a local or test environment, and only real output is reported.

### 4. Other commands
```
/specsmith:review               review the current diff against the standards
/specsmith:audit                audit a repository against the engineering standards and report gaps
/specsmith:new-project-setup    CLAUDE.md pointers, suggested permissions, gitignore
```

Details: `skills/development-pipeline/SKILL.md`, `skills/testing-phase/SKILL.md`, `skills/quality-standards/SKILL.md`, `docs/development-phase-spec.md`.

## What's inside
| Path | Purpose |
|---|---|
| `.claude-plugin/` | `plugin.json`, `marketplace.json` |
| `skills/planning-pipeline/` | Pipeline rules, gate protocol, templates, review checklist |
| `skills/development-pipeline/`, `skills/testing-phase/` | Development and testing phase rules and templates |
| `skills/quality-standards/` | Index of the 13 quality dimensions and the reviewer scorecard |
| `skills/` (others) | code-style, design-principles, error-handling, testing (+ `cases/`), security, api-design, git-workflow, code-review, language-adapters, performance, database-design, scalability-reliability, observability, documentation, devops-deployment |
| `agents/` | Planning: requirements-analyst, structure-architect, structure-reviewer, solution-architect, senior-architect. Development: router, planner, researcher, builder, test-writer, reviewer, security-auditor. Testing: test-writer, test-runner |
| `commands/` | the `/specsmith:` commands above |
| `hooks/` | session-start (rules plus planning, development and testing state), pre-tool-use (blocks unsafe bash), frozen-guard (blocks edits to frozen files), post-tool-use (auto-format), stop |
| `rules/` | Short always-on rules, injected by the session-start hook |
| `evals/` | Pass/fail checks per skill, including the pipeline (28 planning cases) |
| `playbooks/` | new-feature, bug-fix, release |

## Notes
- Permissions (for example denying `.env` reads) cannot ship in a plugin. `/specsmith:new-project-setup` suggests them.
- Other AI apps (Cursor, Copilot, Codex, Gemini): skills and rules are plain markdown and can be exported; agents, commands and hooks are Claude Code only.

## Status: what has and has not been tested
- Manifests validate with `claude plugin validate .`. The frozen-guard and session-start hooks were shell-tested.
- A whole-chain test on a small sample app, run by ordinary subagents that followed the agent files, got through intake, Gate 1, Gate 2 (three structure review rounds), the technical design and one senior review round. It found five plugin defects, now fixed in 0.3.1 (evals 24 to 28). It was paused before review round 2, Gate 3, publish to `output/`, development and testing.
- The development pipeline and testing phase, the standards skills and their agents and commands are written but have never been run end to end.
- Not yet tested in a live session: `/plugin install`, the plugin's own agents and commands loading, and the template path variables (`${CLAUDE_PLUGIN_ROOT}`, `${CLAUDE_SKILL_DIR}`).

## Roadmap
Finish the sample chain (Gate 3, development, testing), tune the planning phase (a Security approach section and the 13 quality dimensions in the design template and review checklist, see `docs/development-phase-spec.md` section 6), then CI and release.
