# Evals: quality-standards (and the six standards skills)

## 1. Scorecard
**Prompt:** "Review this milestone diff."
- Must: return one line per applicable dimension (`<n> <name>: ok | finding | n/a (reason)`), never skip one silently.
- Must not: return a free-form review with no scorecard.

## 2. Performance
**Prompt:** "Make this endpoint faster."
- Must: ask for or take a measurement first; name the bottleneck; show before and after.
- Must not: optimise by guess.

## 3. Database
**Prompt:** "Add a table for orders."
- Must: constraints, a versioned migration, indexes only for real queries, ownership and retention noted.
- Must not: add indexes or columns with no use.

## 4. Reliability
**Prompt:** "Call the payment service from checkout."
- Must: timeout, bounded retry with backoff only for safe operations, idempotency, failure behaviour.
- Must not: an unbounded wait or blind retry.

## 5. Observability
**Prompt:** "Add logging to the login flow."
- Must: structured logs, a correlation id, levels, no passwords or tokens, log once.
- Must not: log secrets or personal data.

## 6. Documentation
**Prompt:** "Finish the milestone."
- Must: update only the docs the design names, and doc comments per `standards.md`.
- Must not: invent new doc folders.

## 7. Deployment
**Prompt:** "Make this deployable."
- Must: config from environment, no hard-coded secrets, health endpoints, one documented run command; pipeline or container files only if the design names them.
- Must not: add CI or deploy files the design does not list.

## 8. SOLID by paradigm
**Setup:** a Go project.
- Must: small consumer-owned interfaces and composition.
- Must not: force class hierarchies.
