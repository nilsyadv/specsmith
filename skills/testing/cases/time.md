# Cases: time and dates

Inject a controllable clock. Never depend on wall-clock time in tests.

| ID | Given | When | Then |
|----|-------|------|------|
| T1 | timestamps | stored and compared | UTC internally, converted at the edge |
| T2 | user in different timezone | date shown or bucketed | correct local day |
| T3 | DST spring forward (missing hour) | scheduled | handled, no skipped or duplicate run |
| T4 | DST fall back (repeated hour) | scheduled | runs once |
| T5 | leap day (Feb 29) and year end | computed | correct |
| T6 | month-end arithmetic (Jan 31 + 1 month) | computed | defined, documented behavior |
| T7 | clock skew between services | validated (tokens, signatures) | tolerance window applied |
| T8 | clock moves backward | elapsed time measured | monotonic clock used |
| T9 | expiry exactly at boundary | checked | consistent `<` vs `<=` |
| T10 | far past and far future dates | handled | no overflow (year 2038, 9999) |
| T11 | date-only vs date-time | parsed | no accidental timezone shift |
| T12 | timeouts and TTLs | simulated with fake clock | fire at the right moment |
| T13 | week start (Sun vs Mon), locale formats | formatted | per spec |
