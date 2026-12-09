---
name: scalability-reliability
description: Language-agnostic rules for scaling and reliability - stateless services, timeouts, bounded retries, idempotency, backpressure, queues, graceful shutdown, health checks, degradation, concurrency safety. Use when building services, background work, integrations or anything shared or parallel.
---

# Scalability and reliability

## Rules
1. **Stateless services.** Keep state in a database, cache or queue, not in process memory, so any instance can serve any request.
2. **Timeout on every outside call.** Network, database, queue and file calls all have a deadline.
3. **Bounded retries.** Retry only safe, transient failures, with a max count, exponential backoff and jitter.
4. **Idempotent operations.** A repeated request or message must not repeat its effect. Use idempotency keys or natural keys.
5. **Backpressure and limits.** Bound queues, pools, concurrency and payload size. Reject or slow down early instead of growing without limit.
6. **Queues with dead letters.** Failed messages go to a dead-letter queue after bounded attempts, with an owner who reviews them.
7. **Graceful shutdown.** On stop signal, stop taking work, finish in-flight work within a deadline, release resources.
8. **Health and readiness.** Liveness says the process is up. Readiness says it can serve, including needed dependencies.
9. **Plan the failure modes.** For each dependency write what happens when it is down, slow or wrong, and how the service degrades.
10. **No hidden shared state.** No mutable globals or singletons that hide coupling between requests.
11. **Concurrency safety.** Guard shared data with locks, atomic operations or ownership by one worker. Prevent races, lost updates and deadlocks.

## Capacity
- Write down capacity assumptions (load, data size, growth) from the NFRs. Unknown means ask, not guess.
- Note the first expected bottleneck and how to scale past it.

## Degradation
- Prefer a reduced answer (cached, partial, queued) over a full outage for non-critical features.
- Fail closed for security decisions (see security).

## Checklist
- [ ] No per-instance state needed to serve a request
- [ ] Timeouts on all outside calls
- [ ] Retries bounded with backoff and jitter, only when safe
- [ ] Handlers and consumers are idempotent
- [ ] Queues, pools and concurrency bounded; dead letters handled
- [ ] Graceful shutdown, health and readiness in place
- [ ] Failure modes and capacity assumptions written down
- [ ] Shared data safe under concurrent access
