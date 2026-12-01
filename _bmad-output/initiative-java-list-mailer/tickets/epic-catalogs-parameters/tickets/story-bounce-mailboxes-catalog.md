---
id: 2
type: story
title: "Bounce mailboxes catalog"
parent: epic-catalogs-parameters
covers: [R2]
after: [1]
hitl: false
risk: medium
refined: true
status: done
---

# Bounce mailboxes catalog

## Description

Admin CRUD bounce mailboxes with per-mailbox poll default 15 min; edit from index → detail.

## Requirements

1. **Acceptance**
   **Given** the current codebase and epic context
   **When** this story is implemented
   **Then** the following holds: Mailbox detail editable from index; poll interval defaults to 15.

2. **Dependencies**
   **Given** upstream work
   **When** starting this story
   **Then** prerequisites are satisfied: #1 Sending paths catalog tracer

## Boundaries

- Stay within epic `epic-catalogs-parameters` scope.
- Prefer extending existing packages over new layers.


## Dependencies

- Story #1: Sending paths catalog tracer (same epic)

## Open items (code-validated 2026-12-01)

_Status: `done`_

- None validated against current code (no deferred gaps recorded)

### Evidence

- Prior status from plan: done
## References

- parent — `_bmad-output/initiative-java-list-mailer/tickets/epic-catalogs-parameters/`
- tickets — `tickets.toml` entry id 2
