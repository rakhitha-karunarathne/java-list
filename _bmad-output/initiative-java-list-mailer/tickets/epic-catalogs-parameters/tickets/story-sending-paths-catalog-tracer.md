---
id: 1
type: story
title: "Sending paths catalog tracer"
parent: epic-catalogs-parameters
covers: [R1, R6]
after: [epic-users-access]
hitl: true
risk: high
refined: true
status: done
---

# Sending paths catalog tracer

## Description

Admin CRUD sending paths (SMTP + From); detail shows Used By; delete blocked while referenced.

## Requirements

1. **Acceptance**
   **Given** the current codebase and epic context
   **When** this story is implemented
   **Then** the following holds: Admin creates a path; delete while referenced fails with Used By links.

2. **Dependencies**
   **Given** upstream work
   **When** starting this story
   **Then** prerequisites are satisfied: epic-users-access

## Boundaries

- Stay within epic `epic-catalogs-parameters` scope.
- Prefer extending existing packages over new layers.


## Dependencies

- External/ref: epic-users-access

## Open items (code-validated 2026-12-01)

_Status: `done`_

- None validated against current code (no deferred gaps recorded)

### Evidence

- Prior status from plan: done
## References

- parent — `_bmad-output/initiative-java-list-mailer/tickets/epic-catalogs-parameters/`
- tickets — `tickets.toml` entry id 1
