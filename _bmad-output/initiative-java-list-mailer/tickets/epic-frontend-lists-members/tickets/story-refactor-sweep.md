---
id: 4
type: story
title: "Refactor sweep"
parent: epic-frontend-lists-members
covers: []
after: [1, 2, 3]
hitl: false
risk: low
refined: true
status: todo
---

# Refactor sweep

## Description

Dedupe table/search/confirm dialogs. No new membership features.

## Requirements

1. No new scope.
2. Lists/Members/consent UI smokes still pass.
3. C8 unchanged.

## Boundaries

- Out: Campaigns UI.


## Dependencies

- Story #1: Lists index detail and bulk add UI (same epic)
- Story #2: Members searchable index and detail UI (same epic)
- Story #3: Member enable disable and consent request UI (same epic)
- Story #5: List detail page sections (settings, members, bulk add) (same epic)


## Open items (code-validated 2026-12-01)

_Status: `todo`_

- Cleanup-only after sibling stories in this frontend epic
- No separate implementation scope until siblings settle

### Evidence

- Refactor sweep leaf; wait on epic siblings

## References

- parent — epic-frontend-lists-members.md

## Notes

- Decision: 2026-10-26 — Frontend Lists & Members.
