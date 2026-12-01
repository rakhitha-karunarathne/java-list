---
id: 1
type: story
title: "List CRUD with path and footer"
parent: epic-lists-members
covers: [R1]
after: [epic-catalogs-parameters]
hitl: true
risk: high
refined: true
status: done
---

# List CRUD with path and footer

## Description

Authorized users CRUD Lists; one Sending path; optional footer/overrides; no public/private flag; detail not sidebar.

## Requirements

1. **Acceptance**
   **Given** the current codebase and epic context
   **When** this story is implemented
   **Then** the following holds: List manager creates List with path; detail opens from index only.

2. **Dependencies**
   **Given** upstream work
   **When** starting this story
   **Then** prerequisites are satisfied: epic-catalogs-parameters

## Boundaries

- Stay within epic `epic-lists-members` scope.
- Prefer extending existing packages over new layers.


## Dependencies

- External/ref: epic-catalogs-parameters

## Open items (code-validated 2026-12-01)

_Status: `done`_

- None validated against current code (no deferred gaps recorded)

### Evidence

- Prior status from plan: done
## References

- parent — `_bmad-output/initiative-java-list-mailer/tickets/epic-lists-members/`
- tickets — `tickets.toml` entry id 1
