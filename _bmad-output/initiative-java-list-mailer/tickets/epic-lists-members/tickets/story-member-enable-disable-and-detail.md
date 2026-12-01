---
id: 4
type: story
title: "Member enable disable and detail"
parent: epic-lists-members
covers: [R3, R6]
after: [3]
hitl: false
risk: high
refined: true
status: done
---

# Member enable disable and detail

## Description

Member detail: lists on/unsubscribed, global Enabled/Disabled + disable_reason, timeline hook; bounce disable ≠ unsubscribe.

## Requirements

1. **Acceptance**
   **Given** the current codebase and epic context
   **When** this story is implemented
   **Then** the following holds: Disable shows reason; Disabled skipped by campaign queue contract; unsub state separate.

2. **Dependencies**
   **Given** upstream work
   **When** starting this story
   **Then** prerequisites are satisfied: #3 Members index searchable scoped

## Boundaries

- Stay within epic `epic-lists-members` scope.
- Prefer extending existing packages over new layers.


## Dependencies

- Story #3: Members index searchable scoped (same epic)

## Open items (code-validated 2026-12-01)

_Status: `done`_

- None validated against current code (no deferred gaps recorded)

### Evidence

- Prior status from plan: done
## References

- parent — `_bmad-output/initiative-java-list-mailer/tickets/epic-lists-members/`
- tickets — `tickets.toml` entry id 4
