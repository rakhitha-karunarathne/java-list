---
id: 4
type: story
title: "Thin kernel ports GUID filter chains"
parent: epic-platform-kernel
covers: [R6]
after: [1]
hitl: false
risk: high
refined: true
status: done
---

# Thin kernel ports GUID filter chains

## Description

Kernel scaffold: GUID ids, Parameters/mailbox/SMTP/scheduler port stubs, empty filter chains + registration API on ports and HTTP endpoints.

## Requirements

1. **Acceptance**
   **Given** the current codebase and epic context
   **When** this story is implemented
   **Then** the following holds: Protected package layout exists; filter-chain registration API compiles; no plugin packs.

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
- tickets — `tickets.toml` entry id 4
