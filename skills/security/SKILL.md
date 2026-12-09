---
name: security
description: Language-agnostic secure coding rules - input validation, secrets, authn/authz, injection, dependencies, least privilege, OWASP checklist. Use when handling input, auth, data, files, network, crypto or dependencies.
---

# Security

## Rules
1. **Never trust input.** Validate type, length, range, format on the server; allow-list over deny-list.
2. **Injection.** Parameterize SQL/queries; no string-built commands, paths or HTML. Escape output for its context.
3. **Secrets.** Never in code, logs, URLs, errors or commits. Load from env or a secret manager. Rotate if leaked.
4. **AuthN/AuthZ.** Check permissions on every request, server side, per resource (prevent IDOR). Deny by default.
5. **Least privilege.** Minimal scopes for tokens, DB users, IAM roles, file modes, containers.
6. **Crypto.** Use vetted libraries and current algorithms. Never roll your own. Hash passwords with bcrypt/scrypt/argon2. TLS everywhere.
7. **Data protection.** Collect the minimum. Keep PII out of logs. Encrypt sensitive data at rest and in transit.
8. **Dependencies.** Pin versions, check licenses, scan for CVEs, prefer maintained packages, remove unused ones.
9. **Files and paths.** Reject path traversal; validate upload type and size; no execution of uploads.
10. **Errors.** Generic messages to users; detail in logs only.

## OWASP Top 10 quick check
- [ ] Broken access control
- [ ] Cryptographic failures
- [ ] Injection (SQL, command, template, XSS)
- [ ] Insecure design (threat-model new features)
- [ ] Misconfiguration (defaults, debug on, open ports)
- [ ] Vulnerable or outdated components
- [ ] Auth failures (weak sessions, no rate limit, no MFA path)
- [ ] Integrity failures (unsigned updates, unsafe deserialization)
- [ ] Logging and monitoring gaps (no audit trail)
- [ ] SSRF (fetching user-supplied URLs)

## Process
- Threat-model features that touch auth, money, PII or file/network input.
- Rate-limit and size-limit public endpoints.
- Report found secrets immediately; do not paste them in chat or commits.
