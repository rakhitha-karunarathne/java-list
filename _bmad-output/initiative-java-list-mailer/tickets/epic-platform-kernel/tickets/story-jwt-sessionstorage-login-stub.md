---
id: 5
type: story
title: "JWT sessionStorage login stub"
parent: epic-platform-kernel
covers: [R6]
after: [3, 4]
hitl: true
risk: high
refined: true
status: done
---

# JWT sessionStorage login stub

## Description

Bearer JWT path with email+password env bootstrap stub; SPA stores JWT in sessionStorage; protected /api ping works.

## Requirements

1. **Acceptance**
   **Given** the current codebase and epic context
   **When** this story is implemented
   **Then** the following holds: Builder opens SPA, signs in with env email/password, hits protected /api ping successfully.

2. **Dependencies**
   **Given** upstream work
   **When** starting this story
   **Then** prerequisites are satisfied: #3 React-in-jar SPA and API fallback, #4 Thin kernel ports GUID filter chains

## Boundaries

- Stay within epic `epic-platform-kernel` scope.
- Prefer extending existing packages over new layers.


## Dependencies

- Story #3: React-in-jar SPA and API fallback (same epic)
- Story #4: Thin kernel ports GUID filter chains (same epic)

## Open items (code-validated 2026-12-01)

_Status: `done`_

- None validated against current code (no deferred gaps recorded)

### Evidence

- Prior status from plan: done
## References

- parent — `_bmad-output/initiative-java-list-mailer/tickets/epic-platform-kernel/`
- tickets — `tickets.toml` entry id 5
