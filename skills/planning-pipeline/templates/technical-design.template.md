# Technical Design: <app name>

Status: draft | in review (round N) | approved
Based on: requirements-baseline.md (baseline hash: <sha>)
Published: output/technical-design.md at Gate 3 (draft lives in docs/design/)
Author: solution-architect | Reviewer: senior-architect

> Rules for this document
> - Every decision cites a requirement ID (R-xxx / F-xx / NFR-xx). A decision with no requirement is marked `UNJUSTIFIED` and must be removed or justified.
> - Facts about libraries, versions or services are tagged `verified (source, date)` or `unverified`. Never state an unverified fact as certain.
> - Code samples are illustrative business logic only, no framework plumbing.
> - Section 15 (Open items) must be empty before sign-off.

## 1. Summary and scope
Goal, in scope (MVP), out of scope, one paragraph each.

## 2. Requirement traceability
| Requirement | Design section | Test approach |
|---|---|---|

## 3. Architecture
- Style chosen and why (cite requirement/NFR).
- Alternatives considered and why rejected.
- Component diagram (text or mermaid) and responsibilities.
- ADR links (relative): decisions/ADR-xxx.md

## 4. Tech stack
| Concern | Choice | Reason (requirement) | Verification |
|---|---|---|---|
| Language | | | |
| Framework | | | |
| Database | | | |
| Messaging / cache | | | |
| Auth | | | |
| Hosting / CI/CD | | | |

## 5. Folder structure
Link to folder-structure.md (relative) and summarize the layer rules.

## 6. Data model
Entities, fields, relations, indexes, constraints, retention. Diagram or table. Migration approach.

## 7. Features and how to implement them
One subsection per feature:
- Requirements covered
- Approach and components involved
- Business-logic sample (illustrative, language-agnostic or in the chosen language)
- Validation rules and error cases
- Edge cases (see skills/testing/cases/)

## 8. API design
- Endpoint / message table: method, path, purpose, auth, request, response, errors
- Request flow (sequence for each key flow)
- Error shape, pagination, idempotency, versioning (skills/api-design)

## 9. Design patterns
| Pattern | Problem it solves here | Where | Trade-off / cost |
|---|---|---|---|
> A pattern with no real problem is removed. No decorative patterns.

## 10. Cross-cutting concerns
Security and authz, error handling and resilience, logging and observability, configuration and secrets, performance and scaling (NFR targets).

## 11. Testing strategy
Levels, tools, case categories used (skills/testing/cases/), data and environments, coverage of failure paths.

## 12. Deployment and operations
Environments, CI/CD gates, release and rollback, monitoring and alerts.

## 13. Development approach
Milestones in order with dependencies, definition of done per milestone, risks to schedule.

## 14. Risks and mitigations
| Risk | Likelihood | Impact | Mitigation | Owner |
|---|---|---|---|---|

## 15. Open items
Must be empty before sign-off. Anything unclear is a question for the user, not a guess.

## 16. Glossary
