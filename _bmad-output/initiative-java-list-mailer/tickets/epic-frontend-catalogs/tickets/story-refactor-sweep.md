---
id: 5
type: story
title: "Refactor sweep"
parent: epic-frontend-catalogs
covers: []
after: [1, 2, 3, 4]
hitl: false
risk: low
refined: true
status: built
---

# Refactor sweep

## Description

Share index/detail table patterns and Used By component across catalog pages. No new catalog features.

## Requirements

1. No new scope.
2. Paths/Footers/Bounce/Notice/Parameters/Users smokes still pass.
3. C8 detail-not-nav unchanged.

## Boundaries

- Out: Lists/Members/Campaigns UIs.


## Dependencies

- Story #1: Sending paths and Footers index-detail UI (same epic)
- Story #2: Bounce mailboxes and Notice path UI (same epic)
- Story #3: Parameters Admin page UI (same epic)
- Story #4: Users index detail and Security MFA panel (same epic)



## Open items (code-validated 2026-12-01)

_Status: `built`_ (refined from explore-agent code check)

- No story completion notes; sweep scope (shared table patterns) only partially centralized
- Blocked/dep: catalog pages stories 1–4

### Evidence

- mailer/frontend/src/catalogUi.jsx — shared Used By / delete-blocked
- mailer/frontend/src/RecordTable.jsx — shared index/detail tables
- mailer/frontend/src/CatalogPages.jsx — still page-specific forms

## References

- parent — epic-frontend-catalogs.md

## Notes

- Decision: 2026-10-26 — Frontend catalogs epic.
