# Cases: boundaries

| ID | Given | When | Then |
|----|-------|------|------|
| B1 | empty collection | processed | returns empty result, no error |
| B2 | collection with 1 item | processed | correct result |
| B3 | collection with N items | processed | correct result |
| B4 | collection with N+1 (limit + 1) | processed | limit enforced |
| B5 | value 0 | used | handled (no divide-by-zero) |
| B6 | value -1 / negative | used | rejected or handled |
| B7 | min and max integer | used | no overflow or wraparound |
| B8 | floating point (0.1+0.2, NaN, Inf) | compared or summed | tolerance or decimal type used |
| B9 | first and last element | indexed | no off-by-one |
| B10 | page size 0, 1, max, max+1 | paginated | clamped or rejected |
| B11 | empty string vs null vs missing | read | semantics distinct and documented |
| B12 | exactly at threshold (>= vs >) | evaluated | correct side of the boundary |
| B13 | very long string / deep nesting | parsed | bounded, no stack overflow |
| B14 | sorted, reverse, duplicates, all equal | sorted or searched | correct and stable |
