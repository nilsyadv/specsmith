---
name: observability
description: Language-agnostic logging and monitoring rules - structured logs, levels, correlation ids, what never to log, log once, metrics, health endpoints, tracing, alerts, audit events. Use when adding logs, metrics, health checks or operational signals.
---

# Observability

## Rules
1. **Structured logs.** Write key-value or JSON entries with a stable message and fields, not free text with values glued in.
2. **Use levels properly.** Error means action needed. Warn means unexpected but handled. Info is key events. Debug is off by default.
3. **Correlation id.** Accept or create a request id at the edge, pass it to every call and include it in every log line.
4. **Never log secrets or personal data.** No passwords, tokens, keys, full payment or ID numbers, or personal details. Mask or leave out.
5. **Log once.** Log an error where it is handled, not at every layer it passes through (see error-handling).
6. **Useful context.** Include operation, ids and outcome so a person can find the cause without the code.

## Metrics
- Track the four signals for each service and dependency: rate, errors, latency and saturation (queues, pools, memory).
- Use bounded label values; never put user ids or free text in labels.

## Health and tracing
- Expose health and readiness endpoints (see scalability-reliability); they reveal no internals.
- Add tracing hooks at boundaries so a request can be followed across services.

## Alerts
- Alert on symptoms users feel (errors, latency, saturation) with an owner and a runbook link, not on every log line.
- Thresholds are set from the NFRs; if unknown, ask.

## Audit events
- Record who did what, to what, when and the result for security-relevant and business-critical actions.
- Audit records are append-only, kept apart from debug logs and hold no secrets.

## Checklist
- [ ] Logs structured, levelled and carry a correlation id
- [ ] No secrets or personal data in logs
- [ ] Errors logged once
- [ ] Rate, errors, latency and saturation measured
- [ ] Health, readiness and tracing hooks present
- [ ] Alerts are actionable and have an owner
- [ ] Audit events recorded where required
