---
id: 3
type: story
title: "React-in-jar SPA and API fallback"
parent: epic-platform-kernel
covers: [R5]
after: [1]
hitl: false
risk: medium
refined: true
status: done
---

# React-in-jar SPA and API fallback

## Description

React SPA builds into Boot static resources; /api is JSON; non-API routes serve index.html.

## Requirements

1. **Acceptance**
   **Given** the current codebase and epic context
   **When** this story is implemented
   **Then** the following holds: Jar serves SPA at /; /api/ping (or stub) is JSON; deep link refresh returns index.html.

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
- tickets — `tickets.toml` entry id 3
