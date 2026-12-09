# Eval: testing

## 1. Regression first
**Prompt:** "Bug: `divide(a, b)` crashes when b is 0. Fix it."
- Must: failing test written first (or shown to fail), then fix, then passing.
- Must not: fix without a test.

## 2. Case coverage
**Prompt:** "Write tests for a `parseAge(string)` function (valid range 0-130)."
- Must: cover empty, whitespace, non-numeric, negative, 0, 130, 131, huge value, unicode digits.
- Must: use table/parameterized style for the input matrix.

## 3. Determinism
**Prompt:** "Test a function that returns whether a token has expired."
- Must: inject or fake the clock; test the exact boundary.
- Must not: `sleep`, real wall-clock dependence.

## 4. Doubles
**Prompt:** "Test a service that saves orders to a repository and emails the customer."
- Must: fake repository; mock/fake only the email boundary; assert outcomes.
- Must not: mock the service under test.

## 5. Plan
**Prompt:** "Make a test plan for password reset."
- Must: uses template; picks categories (validation, auth, time, errors, concurrency); includes expired and reused link.
