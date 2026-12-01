---
id: 3
type: story
title: "Members index searchable scoped"
parent: epic-lists-members
covers: [R5]
after: [2]
hitl: false
risk: medium
refined: true
status: done
---

# Members index searchable scoped

## Description

Sidebar Members index searchable; Admin all / LM scoped; opens Member detail.

## Requirements

1. **Acceptance**
   **Given** the current codebase and epic context
   **When** this story is implemented
   **Then** the following holds: LM sees only their Lists’ Members; search finds an address.

2. **Dependencies**
   **Given** upstream work
   **When** starting this story
   **Then** prerequisites are satisfied: #2 Bulk-paste add members

## Boundaries

- Stay within epic `epic-lists-members` scope.
- Prefer extending existing packages over new layers.


## Dependencies

- Story #2: Bulk-paste add members (same epic)

## Open items (code-validated 2026-12-01)

_Status: `done`_

- None validated against current code (no deferred gaps recorded)

### Evidence

- Prior status from plan: done
## References

- parent — `_bmad-output/initiative-java-list-mailer/tickets/epic-lists-members/`
- tickets — `tickets.toml` entry id 3
