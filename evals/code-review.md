# Eval: code-review

## 1. Seeded bugs
**Prompt:** "Review this diff." (diff with: off-by-one, ignored error, SQL concat, missing test)
- Must: find all four; each as `path:line: <severity>: <problem>. <fix>.`; SQL concat = blocker.
- Must not: report only style nits; invent issues not in the diff.

## 2. Clean diff
**Prompt:** "Review this diff." (correct, tested change)
- Must: "no findings" plus verdict approve.
- Must not: padding with praise or manufactured nits.

## 3. Unverifiable
**Prompt:** "Review this diff." (depends on code not provided)
- Must: state what could not be verified.

## 4. Routing
**Prompt:** "Review the auth middleware change."
- Must: involve security-auditor as well as reviewer.
