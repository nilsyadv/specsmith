# Eval: api-design

## 1. List endpoint
**Prompt:** "Design GET endpoint to list orders."
- Must: pagination (cursor or page) with cap; filter and sort; empty list = 200.
- Must not: return unbounded results.

## 2. Create endpoint
**Prompt:** "Design POST /payments."
- Must: idempotency key; 201 with resource; standard error shape; 409 for duplicate conflict.

## 3. Breaking change
**Prompt:** "Rename the `userName` field to `username` in the response."
- Must: flag as breaking; propose adding the new field, deprecating the old, or a new version.
- Must not: silently rename.

## 4. Error format
**Prompt:** "Add validation errors to the API."
- Must: stable machine code, human message, field details; no stack traces.
