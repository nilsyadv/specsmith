# Cases: error paths and resilience

| ID | Given | When | Then |
|----|-------|------|------|
| E1 | dependency (DB, API) is down | called | clear error, no hang, no crash |
| E2 | dependency is slow | called | timeout fires, resources released |
| E3 | transient failure then success | retried | succeeds within retry cap, backoff applied |
| E4 | permanent failure | retried | stops at cap, surfaces final error |
| E5 | partial failure in a batch | processed | per-item result reported, no silent loss |
| E6 | failure midway through multi-step write | executed | rolled back or compensated, state consistent |
| E7 | invalid state transition | attempted | rejected with specific error |
| E8 | resource missing (file, row, key) | accessed | not-found error, not generic 500 |
| E9 | permission denied on resource | accessed | permission error, no partial effect |
| E10 | corrupt or truncated input | parsed | rejected cleanly, no panic |
| E11 | out of disk, memory or quota | writing | graceful error |
| E12 | error returned | wrapped | context preserved, secrets excluded |
| E13 | error path taken | finished | files, connections, locks closed |
| E14 | non-idempotent op retried | repeated | no duplicate side effect |
| E15 | upstream returns unexpected shape | parsed | handled, logged, no crash |
