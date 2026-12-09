---
description: Review the current diff (or a given path/branch) against the engineering standards
argument-hint: [path | branch | PR]
---

Review `$ARGUMENTS` (default: current uncommitted changes plus the branch diff against the default branch).

1. Use the `reviewer` agent following `${CLAUDE_PLUGIN_ROOT}/skills/code-review/SKILL.md`.
2. If the change touches input, auth, secrets, data or dependencies, also run the `security-auditor` agent in parallel.
3. Detect the project language and apply its adapter in `${CLAUDE_PLUGIN_ROOT}/skills/language-adapters/`.
4. Output one line per finding: `path:line: <severity>: <problem>. <fix>.` then a verdict.
