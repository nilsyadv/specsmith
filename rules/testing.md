# Testing (always on)

- Bug fix = regression test first, watch it fail, then fix.
- New behavior = tests for happy path, boundaries and failure paths.
- Tests are deterministic: no real clock, network or randomness without control.
- Test behavior, not implementation details.
- Run the tests before claiming done. Report failures as they are.

Details: skill `testing`, cases in `skills/testing/cases/`.
