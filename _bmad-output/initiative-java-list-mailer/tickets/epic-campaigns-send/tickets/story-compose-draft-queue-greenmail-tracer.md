---
id: 1
type: story
title: "Compose Draft queue GreenMail tracer"
parent: epic-campaigns-send
covers: [R1, R4, R8]
after: [epic-lists-members]
hitl: true
risk: high
refined: true
status: done
---

# Compose Draft queue GreenMail tracer

## Description

Compose creates Draft Campaign; Queue → Queued→Sending→Finished for one List through smtp-adapter + GreenMail; first-list Sending path.

## Requirements

1. **Acceptance**
   **Given** the current codebase and epic context
   **When** this story is implemented
   **Then** the following holds: Operator queues a one-list Campaign; GreenMail receives messages; status ends Finished.

2. **Dependencies**
   **Given** upstream work
   **When** starting this story
   **Then** prerequisites are satisfied: epic-lists-members

## Boundaries

- Stay within epic `epic-campaigns-send` scope.
- Prefer extending existing packages over new layers.


## Dependencies

- External/ref: epic-lists-members

## Open items (code-validated 2026-12-01)

_Status: `done`_

- None validated against current code (no deferred gaps recorded)

### Evidence

- Prior status from plan: done
## References

- parent — `_bmad-output/initiative-java-list-mailer/tickets/epic-campaigns-send/`
- tickets — `tickets.toml` entry id 1
