# Cases: concurrency and idempotency

| ID | Given | When | Then |
|----|-------|------|------|
| C1 | two parallel writes to same record | executed | no lost update (locking, versioning or atomic op) |
| C2 | duplicate request (same idempotency key) | sent twice | one effect, same response |
| C3 | check-then-act sequence | run in parallel | no race (TOCTOU) |
| C4 | shared in-memory state | accessed by many workers | race detector clean, state consistent |
| C5 | operation cancelled midway | cancel signal | stops, cleans up, no partial state |
| C6 | worker/job crashes midway | restarted | resumes or retries safely, no duplicate effect |
| C7 | lock held, holder dies | other waits | timeout or lease expiry, no deadlock |
| C8 | lock ordering across resources | parallel acquire | consistent order, no deadlock |
| C9 | slow consumer, fast producer | streaming | backpressure or bounded queue |
| C10 | many concurrent requests | load | no unbounded goroutines/threads/connections |
| C11 | out-of-order or duplicate events | consumed | handled idempotently |
| C12 | shutdown during work | SIGTERM | in-flight work drains, then exit |
| C13 | cache stampede on expiry | many readers | single refresh or jitter |
