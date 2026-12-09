# Cases: authentication and authorization

| ID | Given | When | Then |
|----|-------|------|------|
| A1 | no credentials | endpoint called | 401, nothing leaked |
| A2 | malformed token | called | 401 |
| A3 | expired token | called | 401, refresh path works |
| A4 | revoked or logged-out token | called | 401 |
| A5 | valid user, insufficient role | privileged action | 403 |
| A6 | user A requests user B's resource by id | accessed | 403/404, no data leak (IDOR) |
| A7 | tenant X requests tenant Y data | queried | isolated, empty or denied |
| A8 | privilege escalation attempt (edit own role field) | submitted | ignored or rejected |
| A9 | wrong password N times | logging in | rate-limited or locked, same message for unknown user |
| A10 | token tampered (payload or signature) | called | rejected |
| A11 | CSRF-style cross-origin request | state-changing call | blocked |
| A12 | public endpoint | called anonymously | exposes only intended data |
| A13 | secrets/tokens | logged or errored | never appear in logs or responses |
| A14 | password reset or invite link | reused or expired | rejected, single use |
