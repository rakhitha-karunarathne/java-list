---
id: 5
type: story
title: "Refactor sweep"
parent: epic-frontend-ops-mts
covers: []
after: [1, 2, 3, 4]
hitl: false
risk: low
refined: true
status: todo
---

# Refactor sweep

## Description

Share filterable log table component across Ops/Drop/Audit. No new ops features.

## Requirements

1. No new scope.
2. MTS/Drop/Issues/Ops/Attention/Audit smokes still pass.
3. Issues ≠ Drop labeling preserved.

## Boundaries

- Out: new epics.


## Dependencies

- Story #1: MTS inbox detail senders and mappings UI (same epic)
- Story #2: From-domain Issues UI distinct from Drop (same epic)
- Story #3: Drop log and global blocks UI (same epic)
- Story #4: Ops Attention Audit Clearwater polish (same epic)


## Open items (code-validated 2026-12-01)

_Status: `todo`_

- Cleanup-only after sibling stories in this frontend epic
- No separate implementation scope until siblings settle

### Evidence

- Refactor sweep leaf; wait on epic siblings

## References

- parent — epic-frontend-ops-mts.md

## Notes

- Decision: 2026-10-26 — Frontend ops/MTS epic.
