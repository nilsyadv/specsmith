---
name: error-handling
description: Language-agnostic rules for errors - fail fast, no swallowed errors, wrapping with context, validation at boundaries, retries, timeouts. Use when writing code that can fail, does I/O or crosses a boundary.
---

# Error handling

## Rules
1. **Never swallow errors.** No empty catch, no ignored return values. If you truly ignore one, comment why.
2. **Fail fast.** Validate inputs and preconditions at the start; return early.
3. **Add context when propagating.** Say what you were doing and with what (ids, names), never secrets.
4. **Handle once.** Either handle an error or pass it up; do not log and rethrow at every layer.
5. **Distinguish kinds.** Separate expected failures (not found, invalid input) from bugs and infrastructure faults. Callers must be able to tell them apart.
6. **Clean up always.** Close files, connections, locks and transactions on every path (finally/defer/using/RAII).
7. **Do not leak internals.** User-facing errors are safe and helpful; stack traces and SQL stay in logs.

## Boundaries
- Validate all external input (user, network, files, env, other services) at the edge.
- Convert low-level errors to domain errors at module boundaries.

## Resilience
- Every network/IO call has a **timeout**. No unbounded waits.
- Retry only idempotent operations, only transient errors, with exponential backoff + jitter and a cap.
- Use circuit breakers or backoff for failing dependencies.
- Make operations idempotent where retries are possible (idempotency keys).
- Fail closed for security decisions; degrade gracefully for non-critical features.

## Messages
- Good: `load config "app.yaml": permission denied`
- Bad: `error`, `something went wrong`, `failed`

## Checklist
- [ ] No ignored or swallowed errors
- [ ] Context added, secrets excluded
- [ ] Timeouts and cleanup on every I/O path
- [ ] Retries bounded and only for safe operations
- [ ] Error kinds distinguishable by callers
