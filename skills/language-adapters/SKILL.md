---
name: language-adapters
description: Maps the generic engineering rules (style, errors, testing, security, concurrency) to a specific language's idioms and tools. Use after detecting the project's language, before writing code in it.
---

# Language adapters

The other skills are language-neutral. An adapter translates them into one language's idioms, formatter, linter, test runner and pitfalls.

## How to use
1. Detect language(s) from manifests: `go.mod`, `pyproject.toml`/`requirements.txt`, `package.json`/`tsconfig.json`, `Cargo.toml`, `pom.xml`/`build.gradle`, `*.csproj`.
2. Load the matching file below. If none exists, apply the generic skills and use the project's own tooling; offer to add an adapter.
3. Project config (lint rules, formatter settings) always wins over the adapter.

## Available adapters
- `go.md` - Go
- `python.md` - Python
- `typescript.md` - TypeScript / JavaScript

## Adding a new adapter
Copy `_template.md`, fill every section, add it to the list above, and add an eval in `evals/`.
