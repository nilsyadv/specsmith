# Cases: data and persistence

| ID | Given | When | Then |
|----|-------|------|------|
| D1 | duplicate on unique key | inserted | conflict error, no partial row |
| D2 | reference to missing parent (FK) | inserted | rejected |
| D3 | delete parent with children | deleted | cascade or block, per spec |
| D4 | multi-row write fails midway | committed | whole transaction rolled back |
| D5 | migration up on populated DB | applied | data preserved, constraints hold |
| D6 | migration down | applied | reverts cleanly (or documented as irreversible) |
| D7 | migration run twice | applied | idempotent or safely refused |
| D8 | large table | migrated or queried | no long lock, uses index, batched |
| D9 | N+1 pattern | listing with relations | bounded query count |
| D10 | null vs empty vs default | stored and read | round-trips correctly |
| D11 | timestamps and timezones | stored and read | UTC stored, correct on read |
| D12 | unicode and large text | stored | intact, no truncation |
| D13 | soft-deleted record | queried | excluded unless requested |
| D14 | backup and restore | restored | data and schema equal |
| D15 | concurrent update, stale version | saved | optimistic lock conflict surfaced |
| D16 | pagination while data changes | paged | no skipped or duplicated rows |
