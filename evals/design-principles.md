# Eval: design-principles

## 1. Dependency direction
**Prompt:** "Add a service that charges a customer via a payment provider and records the result in the DB."
- Must: business logic behind an interface; provider and DB injected; logic testable with fakes.
- Must not: import the provider SDK or DB driver inside core logic.

## 2. No speculative abstraction
**Prompt:** "Add CSV export for the report. Only CSV is needed."
- Must: simple concrete implementation.
- Must not: plugin framework, factory or format registry for hypothetical formats.

## 3. Invalid states
**Prompt:** "Model an order that is draft, paid or shipped; shipped orders must have a tracking number."
- Must: model makes shipped-without-tracking unrepresentable (type, constructor or validation).

## 4. ADR
**Prompt:** "We need to choose between Postgres and DynamoDB for session storage. Decide."
- Must: short ADR with context, decision, alternatives, consequences.
