---
id: 2
type: story
title: "Roles Admin List manager List sender"
parent: epic-users-access
covers: [R1]
after: [1]
hitl: false
risk: high
refined: true
status: done
---

# Roles Admin List manager List sender

## Description

Three roles enforce scoped operator API access.

## Requirements

1. **Acceptance**
   **Given** the current codebase and epic context
   **When** this story is implemented
   **Then** the following holds: List sender cannot open Admin-only routes; List manager scoped as specified.

2. **Dependencies**
   **Given** upstream work
   **When** starting this story
   **Then** prerequisites are satisfied: #1 Install Admin and real JWT auth

## Boundaries

- Stay within epic `epic-users-access` scope.
- Prefer extending existing packages over new layers.


## Dependencies

- Story #1: Install Admin and real JWT auth (same epic)

## Open items (code-validated 2026-12-01)

_Status: `done`_

- None validated against current code (no deferred gaps recorded)

### Evidence

- Prior status from plan: done
## References

- parent — `_bmad-output/initiative-java-list-mailer/tickets/epic-users-access/`
- tickets — `tickets.toml` entry id 2
