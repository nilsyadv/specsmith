# Playbook: bug fix

1. **Reproduce**: get a failing case. If you cannot reproduce, say so and ask for data.
2. **Write the regression test first**. It must fail for the right reason.
3. **Find the root cause**, not the symptom. Note it in the commit body.
4. **Fix minimally**. No drive-by refactors.
5. **Run** the full relevant test suite, formatter and linter.
6. **Check siblings**: grep for the same pattern elsewhere. Fix or file them.
7. **Review and ship**: `fix:` Conventional Commit, link the issue.

Done when: regression test passes, nothing else broke, root cause is documented.
