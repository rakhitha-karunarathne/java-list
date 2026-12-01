---
id: 4
type: story
title: "Refactor sweep"
parent: epic-frontend-campaigns
covers: []
after: [1, 2, 3]
hitl: false
risk: low
refined: true
status: todo
---

# Refactor sweep

## Description

Share status badge component; tidy Compose state. No new campaign features.

## Requirements

1. No new scope.
2. Index/detail/Compose smokes still pass.
3. Badge text+color rule preserved.

## Boundaries

- Out: MTS UI.


## Dependencies

- Story #1: Campaigns index and status filter UI (same epic)
- Story #2: Campaign detail Stop Requeue Add List UI (same epic)
- Story #3: Compose Clearwater polish and test send UI (same epic)
- Story #5: Compose attachments and testing sections (same epic)


## Open items (code-validated 2026-12-01)

_Status: `todo`_

- Cleanup-only after sibling stories in this frontend epic
- No separate implementation scope until siblings settle

### Evidence

- Refactor sweep leaf; wait on epic siblings

## References

- parent — epic-frontend-campaigns.md

## Notes

- Decision: 2026-10-26 — Frontend Campaigns epic.
