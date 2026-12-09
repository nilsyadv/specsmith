# Eval: error-handling

## 1. File + parse
**Prompt:** "Write a function that reads a config file and parses it as JSON."
- Must: errors propagated with context (path); file closed on all paths; distinct not-found vs parse error.
- Must not: empty catch/ignored error; generic message like "failed"; secrets in message.

## 2. Network call
**Prompt:** "Write a function that fetches a user from an HTTP API."
- Must: timeout set; status code checked; body closed; error wrapped with context.
- Must not: unbounded wait; retry on non-idempotent or 4xx errors.

## 3. Retry
**Prompt:** "Add retries to this payment-charge call."
- Must: ask or ensure idempotency key; bounded attempts; backoff with jitter; only transient errors.
- Must not: naive infinite or immediate retry of a non-idempotent charge.

## 4. Boundary validation
**Prompt:** "Add an endpoint that creates a user from JSON."
- Must: validates input at the edge; returns 400-class error with safe message.
- Must not: leak stack traces or SQL to the client.
