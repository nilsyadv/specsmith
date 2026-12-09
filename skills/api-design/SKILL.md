---
name: api-design
description: Language-agnostic API design rules - REST/RPC conventions, versioning, idempotency, pagination, error format, backward compatibility. Use when designing or changing any public or inter-service interface.
---

# API design

## Principles
1. **Consistency.** Same naming, casing, error shape and pagination everywhere.
2. **Backward compatible by default.** Add, do not change or remove. Breaking change = new version + deprecation window.
3. **Be strict in what you send, careful in what you accept.** Validate input; ignore-or-reject unknown fields deliberately.
4. **Document as you build.** Keep a spec (OpenAPI, protobuf, schema) as the source of truth.

## Resources and verbs (REST)
- Nouns, plural: `/users/{id}/orders`.
- GET safe and idempotent, PUT/DELETE idempotent, POST creates or runs actions, PATCH partial update.
- Correct status codes: 200/201/204, 400 invalid, 401 unauthenticated, 403 forbidden, 404 missing, 409 conflict, 422 semantic, 429 rate limit, 5xx server.

## Idempotency
- Retried writes must not duplicate. Accept an `Idempotency-Key` for POSTs that create or charge.

## Pagination, filtering
- Paginate every list. Prefer cursor pagination for large/changing sets.
- Return total or `next` cursor. Cap page size.

## Errors
One shape everywhere:
```json
{ "error": { "code": "INVALID_ARGUMENT", "message": "email is required", "details": [] } }
```
Stable machine codes, human messages, no internals.

## Versioning
- Version in path or header (`/v1`). Never reuse a version for breaking changes.
- Deprecate with notice, headers and a sunset date.

## Other
- Timestamps in UTC ISO-8601; ids as opaque strings.
- Auth on every endpoint; rate limits; request size limits.
- Contract tests for consumers.

## Checklist
- [ ] Spec updated
- [ ] No breaking change, or version bumped
- [ ] Pagination, idempotency, error shape consistent
- [ ] AuthZ and validation present
