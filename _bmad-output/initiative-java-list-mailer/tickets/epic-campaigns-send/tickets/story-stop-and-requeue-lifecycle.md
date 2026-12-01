---
id: 4
type: story
title: "Stop and Requeue lifecycle"
parent: epic-campaigns-send
covers: [R35]
after: [1]
hitl: false
risk: high
refined: true
status: done
---

# Stop and Requeue lifecycle

## Description

Stop from Draft/Queued/Sending → Stopped; Requeue from Stopped; Finished Requeue only after Add List; new-list addresses excluding already-sent.

## Requirements

1. **Acceptance**
   **Given** the current codebase and epic context
   **When** this story is implemented
   **Then** the following holds: Stop mid-send holds unsent; Requeue continues; Finished+new List requeues only new addresses.

2. **Dependencies**
   **Given** upstream work
   **When** starting this story
   **Then** prerequisites are satisfied: #2 Multi-list dedupe and content compose

## Boundaries

- Stay within epic `epic-campaigns-send` scope.
- Prefer extending existing packages over new layers.


## Dependencies

- Story #2: Multi-list dedupe and content compose (same epic)

## Open items (code-validated 2026-12-01)

_Status: `done`_

- None validated against current code (no deferred gaps recorded)

### Evidence

- Prior status from plan: done
## References

- parent — `_bmad-output/initiative-java-list-mailer/tickets/epic-campaigns-send/`
- tickets — `tickets.toml` entry id 4
