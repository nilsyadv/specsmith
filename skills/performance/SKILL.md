---
name: performance
description: Language-agnostic performance rules - measure first, profile, budgets from NFRs, N+1, unbounded work, caching, pagination, resource limits, benchmarks. Use when writing hot paths, queries, loops over data, caches or anything with a speed or capacity target.
---

# Performance

## Rules
1. **Measure before optimising.** No change for speed without a baseline number and a reason. Correct and clear first.
2. **Profile, do not guess.** Find the real bottleneck with a profiler or timing, then fix that one.
3. **Budgets come from NFRs.** Targets (latency, throughput, memory) are taken from the approved requirements. If none exist, ask; do not invent them.
4. **Know the algorithmic cost.** State the time and space cost of code that loops over growing data. Avoid nested scans where an index, map or set works.
5. **No N+1.** Do not query or call a service inside a loop. Batch, join or prefetch.
6. **No unbounded work.** Every list, read, batch, queue and payload has an upper bound. Paginate or stream large results.
7. **Cache with rules.** A cache states what it holds, its key, its expiry and what invalidates it. No cache without an invalidation rule.
8. **Limit resources.** Set caps on memory, connections, threads, request size and concurrency.
9. **Do not block hot paths.** Keep slow I/O and heavy work out of request paths; move it to background work.

## Pagination and streaming
- Prefer cursor or keyset paging for large or changing data.
- Stream big files and result sets instead of loading all into memory.

## Benchmarks as evidence
- A claim of "faster" needs a before and after run on the same input and machine.
- Keep repeatable benchmarks for critical paths; record the result in the PR or design notes.

## When a target was not measured
Say so plainly. Report: the target, "not measured", why, the risk, and how it will be measured. Never state a performance result you did not observe.

## Checklist
- [ ] Baseline and profile exist before any optimisation
- [ ] Targets traced to NFRs, or marked unknown and asked
- [ ] No N+1 and no unbounded loops, reads or queues
- [ ] Caches have key, expiry and invalidation rule
- [ ] Limits set for memory, connections and request size
- [ ] Unmeasured targets reported as not measured
