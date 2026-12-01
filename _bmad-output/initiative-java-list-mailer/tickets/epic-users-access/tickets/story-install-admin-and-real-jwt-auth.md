---
id: 1
type: story
title: "Install Admin and real JWT auth"
parent: epic-users-access
covers: [R1, R3]
after: [epic-platform-kernel]
hitl: true
risk: high
refined: true
status: done
---

# Install Admin and real JWT auth

## Description

Fresh install seeds initial Admin; user store with email+password; JWT Bearer replaces platform stub for /api.

## Requirements

1. **Acceptance**
   **Given** the current codebase and epic context
   **When** this story is implemented
   **Then** the following holds: Fresh compose/install yields Admin; email login returns JWT; stub env-only path retired for operator API.

2. **Dependencies**
   **Given** upstream work
   **When** starting this story
   **Then** prerequisites are satisfied: epic-platform-kernel

## Boundaries

- Stay within epic `epic-users-access` scope.
- Prefer extending existing packages over new layers.


## Dependencies

- External/ref: epic-platform-kernel

## Open items (code-validated 2026-12-01)

_Status: `done`_

- None validated against current code (no deferred gaps recorded)

### Evidence

- Prior status from plan: done
## References

- parent — `_bmad-output/initiative-java-list-mailer/tickets/epic-users-access/`
- tickets — `tickets.toml` entry id 1
