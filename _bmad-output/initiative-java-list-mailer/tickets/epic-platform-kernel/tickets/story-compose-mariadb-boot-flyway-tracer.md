---
id: 1
type: story
title: "Compose MariaDB Boot Flyway tracer"
parent: epic-platform-kernel
covers: [R2, R4]
after: []
hitl: true
risk: high
refined: true
status: done
---

# Compose MariaDB Boot Flyway tracer

## Description

Maven single-module Spring Boot app starts with Flyway against MariaDB in Docker Compose; ddl-auto validate/none; empty schema migrates.

## Requirements

1. **Acceptance**
   **Given** the current codebase and epic context
   **When** this story is implemented
   **Then** the following holds: docker compose up brings app + MariaDB; Flyway runs; app health responds.

2. **Dependencies**
   **Given** upstream work
   **When** starting this story
   **Then** prerequisites are satisfied: None

## Boundaries

- Stay within epic `epic-platform-kernel` scope.
- Prefer extending existing packages over new layers.


## Dependencies

- None (no `after` edges in tickets.toml)

## Open items (code-validated 2026-12-01)

_Status: `done`_

- None validated against current code (no deferred gaps recorded)

### Evidence

- Prior status from plan: done
## References

- parent — `_bmad-output/initiative-java-list-mailer/tickets/epic-platform-kernel/`
- tickets — `tickets.toml` entry id 1
