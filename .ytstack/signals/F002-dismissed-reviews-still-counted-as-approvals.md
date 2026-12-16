---
id: F002
key: lesson:review:dismissed-review-counted
source: review
kind: lesson
state: fixed
first_seen: 2026-12-16T20:26:34Z
last_seen: 2026-12-16T20:26:34Z
count: 1
ref: none
reopens: none
target: check:tests/ytstack-finish-lane.test.sh
---

# F002 -- Dismissed reviews still counted as approvals

## What was seen

### read 2026-12-16T20:26:34Z

    The review filter at 27e3fd5 kept a dismissed approval. Its old body satisfied the named reviewer check reported in PR #108.

## Assessment

The filter checked the commit and pending state but kept dismissed reviews.
The tests can observe both the decision and the call to merge.

## Next

Exclude dismissed reviews before selecting the latest verdict or checking
for outstanding change requests.
