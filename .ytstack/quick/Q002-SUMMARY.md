---
kind: quick
id: Q002
closed: 2026-12-16T20:36:21Z
verification: passed
---

# Q002 -- Summary

## Commits

- `f05a271` -- Q002: exclude dismissed reviews before selecting a verdict

## Outcome

The filter excluded dismissed reviews before evaluating the newest verdict
and any change requests. With only a dismissed approval, the test host
received no merge call.

## Verification

`bash tests/ytstack-finish-lane.test.sh` reported `244 passed, 0 failed`
on Linux and macOS. All seven new checks failed before the fix.
