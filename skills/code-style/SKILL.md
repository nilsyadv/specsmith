---
name: code-style
description: Language-agnostic rules for naming, function size, file layout, comments, dead code and formatting. Use when writing or reviewing any code.
---

# Code style

## Principles
1. **Match the project first.** Existing conventions beat these defaults.
2. **Readability over cleverness.** Code is read far more than written.
3. **Let tools format.** Use the project's formatter and linter; do not argue style by hand.

## Naming
- Names reveal intent: `retryCount`, not `n`. Avoid abbreviations except universal ones (`id`, `url`).
- Booleans read as questions: `isValid`, `hasAccess`.
- Functions are verbs, types/classes are nouns.
- One concept, one word across the codebase (do not mix `fetch/get/load`).
- Constants replace magic numbers and strings.

## Functions
- Do one thing. If you need "and" to describe it, split it.
- Aim for under ~40 lines and ~4 parameters; group related params into an object/struct.
- Early returns over deep nesting (max ~3 levels).
- Avoid boolean flag parameters that switch behavior; split into two functions.
- Prefer pure functions; isolate side effects at the edges.

## Files and modules
- One responsibility per file/module. Group by feature or domain, not by technical layer alone.
- Public surface small and documented; internals private by default.
- No circular dependencies.

## Comments
- Explain **why**, constraints and non-obvious decisions. Never restate the code.
- Delete commented-out code and stale TODOs. A TODO needs an owner or issue link.
- Public APIs get doc comments: purpose, inputs, outputs, errors.

## Dead code and duplication
- Remove unused code, imports and flags.
- Duplicate twice, abstract on the third time. Wrong abstraction costs more than duplication.

## Checklist
- [ ] Names clear without reading the body
- [ ] No function does more than one thing
- [ ] No magic values, dead code or stale comments
- [ ] Formatter and linter pass
