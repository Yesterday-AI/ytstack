---
kind: quick
id: Q002
created: 2026-12-16T20:26:12Z
status: done
branch: fix/exclude-dismissed-reviews-01a27f0b
---

# Q002 -- Exclude dismissed reviews before selecting a verdict

## Files

- `bin/ytstack-finish-lane` selects current reviews.
- `tests/ytstack-finish-lane.test.sh` covers gates, waiting and merging.

## Verification

Run `bash tests/ytstack-finish-lane.test.sh` on Linux and macOS.
