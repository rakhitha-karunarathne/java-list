---
id: 5
type: story
title: "MFA mandatory Parameter enforcement"
parent: epic-users-access
covers: [R1, R3]
after: [4]
hitl: false
risk: medium
refined: true
status: done
---

# MFA mandatory Parameter enforcement

## Description

Login reads Parameters MFA-mandatory (seed default off; Admin UI in catalogs epic). When on, require TOTP or force enroll; MFA secrets never in Parameters.

## Requirements

1. **Acceptance**
   **Given** the current codebase and epic context
   **When** this story is implemented
   **Then** the following holds: Flipping the Parameter seed/value on forces enroll/challenge; secrets not in Parameters store.

2. **Dependencies**
   **Given** upstream work
   **When** starting this story
   **Then** prerequisites are satisfied: #4 TOTP enroll unenroll and login challenge

## Boundaries

- Stay within epic `epic-users-access` scope.
- Prefer extending existing packages over new layers.


## Dependencies

- Story #4: TOTP enroll unenroll and login challenge (same epic)

## Open items (code-validated 2026-12-01)

_Status: `done`_

- None validated against current code (no deferred gaps recorded)

### Evidence

- Prior status from plan: done
## References

- parent — `_bmad-output/initiative-java-list-mailer/tickets/epic-users-access/`
- tickets — `tickets.toml` entry id 5
