---
name: documentation
description: Language-agnostic documentation rules - README essentials, doc comments on public items, API description in sync, ADRs, decision changelog, runbooks, no stale docs. Use when adding or changing behaviour, public interfaces, setup steps or lasting design choices.
---

# Documentation

## Rules
1. **Docs change with the code.** Update docs in the same change. Stale docs are bugs.
2. **Document only what the approved design names.** Do not invent doc folders or doc types. If a doc is needed and not in the design, ask.
3. **Explain why, not what.** Code shows what. Comments and docs explain intent, limits and trade-offs.
4. **Plain words.** Short sentences, concrete examples, no hype.
5. **One source of truth.** Link instead of copying.

## README essentials
- What the project is and who it is for.
- Prerequisites, how to build, run and test (see devops-deployment).
- Configuration names and meaning, never real secret values.
- Where to find deeper docs.

## Code and API
- Doc comments on every public function, type and endpoint: purpose, inputs, outputs, errors, side effects.
- Keep the API description (for example an OpenAPI file) in sync with real behaviour; check it in review.

## Decisions
- Record lasting choices as short ADRs: context, decision, alternatives, consequences (see design-principles).
- Keep a changelog of decisions and notable changes; superseded ADRs are marked, not deleted.

## Runbook basics
For anything operated in production: how to start and stop, health signals, common failures with fixes, who to contact, how to roll back.

## Checklist
- [ ] README lets a new person build, run and test
- [ ] Public items have doc comments
- [ ] API description matches behaviour
- [ ] Lasting choices have an ADR; changelog updated
- [ ] Runbook basics exist where the system is operated
- [ ] Docs updated in this change; only design-named docs added
