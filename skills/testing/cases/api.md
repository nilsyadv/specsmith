# Cases: API and contracts

| ID | Given | When | Then |
|----|-------|------|------|
| P1 | valid request | called | correct status, body matches schema |
| P2 | missing required field | called | 400/422 with field-level error in standard shape |
| P3 | unknown route or id | called | 404 |
| P4 | wrong method | called | 405 |
| P5 | wrong content type or malformed body | called | 400/415, no crash |
| P6 | list endpoint, empty result | called | 200 with empty list, not 404 |
| P7 | pagination: first, middle, last, beyond last | called | correct slice, correct next cursor |
| P8 | filters and sorting combined | called | correct, stable order |
| P9 | POST retried with same idempotency key | called twice | one resource created |
| P10 | PUT/DELETE repeated | called twice | same end state, no error escalation |
| P11 | old client, new server (extra response fields) | called | old client still works |
| P12 | new client, old server version | called | graceful, or version-gated |
| P13 | rate limit exceeded | burst | 429 with retry hint |
| P14 | oversized body | sent | 413 |
| P15 | response headers | inspected | correct caching, content type, security headers |
| P16 | errors | returned | stable machine code, no stack trace or SQL |
| P17 | consumer contract | provider changes | contract tests still pass |
