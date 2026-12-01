---
id: 3
type: story
title: "Per-list manage and send grants"
parent: epic-users-access
covers: [R2]
after: [2]
hitl: false
risk: high
refined: true
status: done
---

# Per-list manage and send grants

## Description

User detail edits per-List manage/send grants; remove takes effect immediately; Admin needs no list grants.

## Requirements

1. **Acceptance**
   **Given** the current codebase and epic context
   **When** this story is implemented
   **Then** the following holds: Grant removal blocks that List’s API on next request; Admin accesses Lists without grants.

2. **Dependencies**
   **Given** upstream work
   **When** starting this story
   **Then** prerequisites are satisfied: #2 Roles Admin List manager List sender

## Boundaries

- Stay within epic `epic-users-access` scope.
- Prefer extending existing packages over new layers.


## Dependencies

- Story #2: Roles Admin List manager List sender (same epic)

## Open items (code-validated 2026-12-01)

_Status: `done`_

- None validated against current code (no deferred gaps recorded)

### Evidence

- Prior status from plan: done
## References

- parent — `_bmad-output/initiative-java-list-mailer/tickets/epic-users-access/`
- tickets — `tickets.toml` entry id 3
