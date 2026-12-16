---
id: F001
key: lesson:ci:shell-escape-loss
source: ci
kind: lesson
state: fixed
first_seen: 2026-12-16T20:12:30Z
last_seen: 2026-12-16T20:12:30Z
count: 1
ref: none
reopens: none
target: check:tests/ytstack-finish-lane.test.sh
---

# F001 -- Bash changed the reviewer filter before jq parsed it

## What was seen

### read 2026-12-16T20:12:30Z

    On 27e3fd5 and PR #111 the Ubuntu suite failed because Bash consumed backslashes when it inserted the reviewer filter into jq.

## Assessment

Bash changed the jq filter during substitution. The Linux suite exercises the
same command as the host and checks which reviewer counts.

## Next

Use a literal suffix and check both `rev[bot]` and `revbot` against `rev`.
