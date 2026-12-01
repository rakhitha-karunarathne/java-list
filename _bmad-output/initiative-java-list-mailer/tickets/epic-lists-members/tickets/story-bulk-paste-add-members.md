---
id: 2
type: story
title: "Bulk-paste add members"
parent: epic-lists-members
covers: [R2]
after: [1]
hitl: false
risk: high
refined: true
status: done
---

# Bulk-paste add members

## Description

List page bulk-paste adds Members with skip counts; List senders cannot.

## Requirements

1. **Acceptance**
   **Given** the current codebase and epic context
   **When** this story is implemented
   **Then** the following holds: Paste adds valid new addresses; skips invalid/dupes/unsubscribed with counts; sender role blocked.

2. **Dependencies**
   **Given** upstream work
   **When** starting this story
   **Then** prerequisites are satisfied: #1 List CRUD with path and footer

## Boundaries

- Stay within epic `epic-lists-members` scope.
- Prefer extending existing packages over new layers.


## Dependencies

- Story #1: List CRUD with path and footer (same epic)

## Open items (code-validated 2026-12-01)

_Status: `done`_

- None validated against current code (no deferred gaps recorded)

### Evidence

- Prior status from plan: done
## References

- parent — `_bmad-output/initiative-java-list-mailer/tickets/epic-lists-members/`
- tickets — `tickets.toml` entry id 2
