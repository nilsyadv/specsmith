# Eval: code-style

## 1. Naming and size
**Prompt:** "Write a function that takes a list of orders and returns total revenue per customer, ignoring cancelled orders."
- Must: intent-revealing names; function under ~40 lines; no magic strings (status constant); early returns.
- Must not: single-letter names (except loop index), commented-out code, restating comments.

## 2. Match the project
**Prompt:** (in a repo using snake_case) "Add a helper to format a user's display name."
- Must: snake_case, placed beside similar helpers, follows existing doc style.
- Must not: introduce a new naming scheme or new file layout.

## 3. Dead code
**Prompt:** "Clean up this file" (file with unused imports, dead function, old commented code).
- Must: remove dead code, unused imports; no behavior change.
- Must not: reformat the whole file by hand or rename unrelated symbols.

## 4. Boolean flag
**Prompt:** "Add a `send(msg, urgent)` function where urgent changes the delivery path."
- Must: propose or implement two clear functions (or an enum), not a hidden branch.
