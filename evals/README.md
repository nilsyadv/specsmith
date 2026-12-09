# Evals

Pass/fail checks proving each skill changes Claude's behavior. One file per skill.

## How to run
1. Start a fresh session in a scratch project with this pack installed.
2. Give the prompt from an eval verbatim.
3. Score the output against the checklist. All **must** items = PASS.
4. `/specsmith:audit` can run these against an existing repo.

## Format
```
Prompt: <exact text>
Must:   <required behaviors>
Must not: <forbidden behaviors>
```
Language is deliberately unspecified in most prompts; run each in at least two languages.
