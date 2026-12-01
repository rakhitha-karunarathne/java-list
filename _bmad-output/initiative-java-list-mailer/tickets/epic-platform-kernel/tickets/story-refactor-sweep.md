---
id: 7
type: story
title: "Refactor sweep"
parent: epic-platform-kernel
covers: []
after: [1, 2, 3, 4, 5, 6]
hitl: false
risk: low
refined: true
status: done
---

# Refactor sweep

## Description

Cleanup only from plans/reviews deferred in this epic; no new scope.

## Requirements

1. **Acceptance**
   **Given** the current codebase and epic context
   **When** this story is implemented
   **Then** the following holds: Build and compose smoke still pass; no new features.

2. **Dependencies**
   **Given** upstream work
   **When** starting this story
   **Then** prerequisites are satisfied: #1 Compose MariaDB Boot Flyway tracer, #2 phpMyAdmin private and GreenMail test profile, #3 React-in-jar SPA and API fallback, #4 Thin kernel ports GUID filter chains, #5 JWT sessionStorage login stub, #6 Parameters Public base URL seed and secrets placement

## Boundaries

- Stay within epic `epic-platform-kernel` scope.
- Prefer extending existing packages over new layers.


## Dependencies

- Story #1: Compose MariaDB Boot Flyway tracer (same epic)
- Story #2: phpMyAdmin private and GreenMail test profile (same epic)
- Story #3: React-in-jar SPA and API fallback (same epic)
- Story #4: Thin kernel ports GUID filter chains (same epic)
- Story #5: JWT sessionStorage login stub (same epic)
- Story #6: Parameters Public base URL seed and secrets placement (same epic)

## Open items (code-validated 2026-12-01)

_Status: `done`_

- None validated against current code (no deferred gaps recorded)

### Evidence

- Prior status from plan: done
## References

- parent — `_bmad-output/initiative-java-list-mailer/tickets/epic-platform-kernel/`
- tickets — `tickets.toml` entry id 7
