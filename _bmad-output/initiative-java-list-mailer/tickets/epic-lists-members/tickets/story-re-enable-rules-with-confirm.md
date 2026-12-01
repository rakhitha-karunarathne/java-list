---
id: 5
type: story
title: "Re-enable rules with confirm"
parent: epic-lists-members
covers: [R4]
after: [4]
hitl: false
risk: medium
refined: true
status: done
---

# Re-enable rules with confirm

## Description

Manual re-enable or re-add-to-list with confirm clears streaks unless unsubscribed on that List; opens never auto re-enable.

## Requirements

1. **Acceptance**
   **Given** the current codebase and epic context
   **When** this story is implemented
   **Then** the following holds: Re-add with confirm re-enables; unsubscribed re-add ignored; open does not re-enable.

2. **Dependencies**
   **Given** upstream work
   **When** starting this story
   **Then** prerequisites are satisfied: #4 Member enable disable and detail

## Boundaries

- Stay within epic `epic-lists-members` scope.
- Prefer extending existing packages over new layers.


## Dependencies

- Story #4: Member enable disable and detail (same epic)

## Open items (code-validated 2026-12-01)

_Status: `done`_

- None validated against current code (no deferred gaps recorded)

### Evidence

- Prior status from plan: done
## References

- parent — `_bmad-output/initiative-java-list-mailer/tickets/epic-lists-members/`
- tickets — `tickets.toml` entry id 5
