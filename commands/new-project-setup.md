---
description: Set up a project to use this plugin's standards (CLAUDE.md pointers, permissions, gitignore) after the plugin is installed
argument-hint: [path]
---

Set up `$ARGUMENTS` (default: current repo). The plugin already supplies skills, agents, commands and hooks, so do **not** copy them. Ask before changing any existing file.

1. Detect language(s), package manager, formatter, linter, test runner.
2. Create or extend the project's `CLAUDE.md` with: stack, build/test/lint commands, and the non-negotiable rules from the plugin's `rules/` folder.
3. Fill the language adapter's tool commands (skill `language-adapters`) into `CLAUDE.md`.
4. Suggest `.claude/settings.json` permissions (deny reading `.env*`, deny force-push). Plugins cannot ship permissions. Merge, never replace.
5. Add `.gitignore` entries for `CLAUDE.local.md` and `.claude/settings.local.json`.
6. Offer `/specsmith:plan-init` if the project has no approved design yet.
7. Report what was created, skipped and what needs the user's decision.
