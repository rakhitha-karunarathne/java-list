---
id: 2
type: story
title: "phpMyAdmin private and GreenMail test profile"
parent: epic-platform-kernel
covers: [R3]
after: [1]
hitl: false
risk: medium
refined: true
status: done
---

# phpMyAdmin private and GreenMail test profile

## Description

Default Compose includes phpMyAdmin on tools/private only; profile test adds GreenMail; app can point SMTP/IMAP stubs at it.

## Requirements

1. **Acceptance**
   **Given** the current codebase and epic context
   **When** this story is implemented
   **Then** the following holds: phpMyAdmin not on public compose ports; compose --profile test starts GreenMail; app config documents pointing adaptors at it.

2. **Dependencies**
   **Given** upstream work
   **When** starting this story
   **Then** prerequisites are satisfied: #1 Compose MariaDB Boot Flyway tracer

## Boundaries

- Stay within epic `epic-platform-kernel` scope.
- Prefer extending existing packages over new layers.


## Dependencies

- Story #1: Compose MariaDB Boot Flyway tracer (same epic)

## Open items (code-validated 2026-12-01)

_Status: `done`_

- None validated against current code (no deferred gaps recorded)

### Evidence

- Prior status from plan: done
## References

- parent — `_bmad-output/initiative-java-list-mailer/tickets/epic-platform-kernel/`
- tickets — `tickets.toml` entry id 2
