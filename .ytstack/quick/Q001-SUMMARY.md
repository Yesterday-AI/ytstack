---
kind: quick
id: Q001
closed: 2026-12-16T20:21:07Z
verification: passed
---

# Q001 -- Summary

## Commits

- `dadcec0` -- Q001: match the literal GitHub bot suffix across Bash versions

## Outcome

The filter removed the literal `[bot]` suffix without passing backslashes
through Bash substitution. The tests accepted `rev[bot]` for `rev` and
rejected `revbot`.

## Verification

`bash tests/ytstack-finish-lane.test.sh` reported `237 passed, 0 failed`
on Linux and macOS. Before the fix, Linux reported 11 failures.
