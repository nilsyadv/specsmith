# Cases: input validation

Format: **Given / When / Then**. Apply to every field and entry point.

| ID | Given | When | Then |
|----|-------|------|------|
| V1 | empty string | submitted | rejected or default applied, per spec |
| V2 | null / missing field | submitted | rejected with field-specific error |
| V3 | whitespace only | submitted | treated as empty |
| V4 | leading/trailing spaces | submitted | trimmed or rejected consistently |
| V5 | length = max | submitted | accepted |
| V6 | length = max + 1 | submitted | rejected |
| V7 | wrong type (string for number, etc.) | submitted | rejected, no crash |
| V8 | number out of range | submitted | rejected |
| V9 | unicode, emoji, RTL, combining chars | submitted | stored and returned intact |
| V10 | very large payload | submitted | rejected by size limit, not OOM |
| V11 | injection strings (`' OR 1=1 --`, `<script>`, `../../etc/passwd`, `$(cmd)`) | submitted | treated as data, never executed |
| V12 | unexpected extra fields | submitted | ignored or rejected per policy |
| V13 | malformed format (email, URL, date, JSON) | submitted | rejected with clear error |
| V14 | duplicate values where unique required | submitted | rejected with conflict error |
| V15 | case variants (`A@x.com` vs `a@x.com`) | submitted | normalized consistently |
