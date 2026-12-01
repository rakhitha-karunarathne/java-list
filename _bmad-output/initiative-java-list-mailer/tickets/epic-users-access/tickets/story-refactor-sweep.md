---
id: 6
type: story
title: "Refactor sweep"
parent: epic-users-access
covers: []
after: [1, 2, 3, 4, 5]
hitl: false
risk: low
refined: true
status: done
---

# Refactor sweep

## Description

Cleanup only; no new scope.

## Requirements

1. **Acceptance**
   **Given** the current codebase and epic context
   **When** this story is implemented
   **Then** the following holds: Auth smoke (Admin login, grant check, MFA enroll) still passes.

2. **Dependencies**
   **Given** upstream work
   **When** starting this story
   **Then** prerequisites are satisfied: #1 Install Admin and real JWT auth, #2 Roles Admin List manager List sender, #3 Per-list manage and send grants, #4 TOTP enroll unenroll and login challenge, #5 MFA mandatory Parameter enforcement

## Boundaries

- Stay within epic `epic-users-access` scope.
- Prefer extending existing packages over new layers.


## Dependencies

- Story #1: Install Admin and real JWT auth (same epic)
- Story #2: Roles Admin List manager List sender (same epic)
- Story #3: Per-list manage and send grants (same epic)
- Story #4: TOTP enroll unenroll and login challenge (same epic)
- Story #5: MFA mandatory Parameter enforcement (same epic)

## Open items (code-validated 2026-12-01)

_Status: `done`_

- None validated against current code (no deferred gaps recorded)

### Evidence

- Prior status from plan: done
## References

- parent — `_bmad-output/initiative-java-list-mailer/tickets/epic-users-access/`
- tickets — `tickets.toml` entry id 6
