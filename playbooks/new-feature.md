# Playbook: new feature

1. **Research** (researcher): read related code, find conventions, list constraints. Skill: `language-adapters`.
2. **Plan** (planner): goal, non-goals, approach, files touched, risks, test plan. Use `testing/test-plan-template.md`.
3. **Confirm** the plan with the user if it changes public APIs, data or behavior.
4. **Build** (builder): small steps, tests alongside code. Skills: `code-style`, `design-principles`, `error-handling`, `api-design`.
5. **Test**: cover cases from `testing/cases/` that apply. Run formatter, linter, tests.
6. **Review** (reviewer): `/specsmith:review`. Add security-auditor if input, auth, data or secrets are touched.
7. **Ship**: Conventional Commit, PR with description, risks and test evidence. Skill: `git-workflow`.

Done when: tests pass, review has no blockers, docs/changelog updated.
