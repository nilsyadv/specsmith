# Project standards

Status: DRAFT | APPROVED <date>, sha256 <hash>
Source: approved design (output/), user answers (docs/dev/clarifications.md), existing code conventions.
Tags: [design] read from the approved design, [confirmed] user answered, [existing] taken from existing code, [agent-proposed] needs the user's yes.

## 1. From the approved design (read, not re-asked)
- System style:
- Internal structure:
- Stack:
- Security approach:
- API rules:

## 2. Code approach
- Paradigm (object-oriented | functional | mixed):
- Patterns in use (repository, dependency injection, factory, events...):
- Principles: DRY with the rule of three, KISS, YAGNI, composition over inheritance, business logic free of frameworks, no premature optimisation.

## 3. Languages and tools
| Path or module | Language | Adapter | Formatter | Linter | Test command |
|---|---|---|---|---|---|

## 4. Conventions
- Naming (from the adapter, plus project rules):
- Error handling and error types:
- Logging format; never logged:
- Function and file size limits:
- Comments and doc comments:
- Test naming and structure:
- Dependency approval: see docs/dev/dependencies.md
- Commit message style:

## 5. Quality dimensions
| # | Dimension | Applies? | Note or reason for n/a |
|---|---|---|---|
| 1 | Code quality and readability | | |
| 2 | Architecture and design | | |
| 3 | SOLID principles | | |
| 4 | Error handling | | |
| 5 | Performance and optimisation | | |
| 6 | Security | | |
| 7 | Database design and data management | | |
| 8 | Scalability and reliability | | |
| 9 | Testing | | |
| 10 | Logging and monitoring | | |
| 11 | API design | | |
| 12 | Documentation and maintainability | | |
| 13 | Deployment and DevOps | | |

## 6. Enforcement
- Linter config:
- Import-direction check:
- Reviewer checklist (generated from sections 2 to 5):

## 7. Conflicts shown to the user
- (none)
