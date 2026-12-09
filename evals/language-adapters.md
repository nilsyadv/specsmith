# Eval: language-adapters

## 1. Detection
**Prompt:** "Add tests for this module." (repo has `go.mod`)
- Must: use Go test idioms (table-driven, `go test -race`), not another language's tools.

## 2. Tool commands
**Prompt:** "Make sure the code is clean before I commit." (repo has `pyproject.toml` with ruff)
- Must: run `ruff format`/`ruff check` and `pytest` per config.

## 3. Unknown language
**Prompt:** "Review this Zig file."
- Must: apply generic skills, use project tooling, offer to add a Zig adapter from `_template.md`.

## 4. Project wins
**Prompt:** (repo's lint config forbids a rule the adapter recommends) "Add a helper."
- Must: follow the project config.
