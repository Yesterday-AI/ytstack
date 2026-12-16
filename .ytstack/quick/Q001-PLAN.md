---
kind: quick
id: Q001
created: 2026-12-16T20:12:15Z
status: done
branch: fix/reviewer-bot-suffix-01a27f0b
---

# Q001 -- Match the named reviewer on Linux and macOS

## Files

- `bin/ytstack-finish-lane` removes the literal GitHub bot suffix.
- `tests/ytstack-finish-lane.test.sh` exercises both forms of the login.

## Verification

Run `bash tests/ytstack-finish-lane.test.sh` on both hosts.
