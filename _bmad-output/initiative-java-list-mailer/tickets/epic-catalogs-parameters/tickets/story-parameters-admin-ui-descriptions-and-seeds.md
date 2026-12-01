---
id: 5
type: story
title: "Parameters Admin UI descriptions and seeds"
parent: epic-catalogs-parameters
covers: [R5, R7, R8]
after: [1]
hitl: false
risk: high
refined: true
status: done
---

# Parameters Admin UI descriptions and seeds

## Description

Admin Parameters page: each field shows description (purpose, values, range); seeds include ops log 90d, VERP off, MFA mandatory off, Public base URL, audit retention.

## Requirements

1. **Acceptance**
   **Given** the current codebase and epic context
   **When** this story is implemented
   **Then** the following holds: Parameters page shows descriptions; MFA mandatory and VERP defaults off; Public base URL editable.

2. **Dependencies**
   **Given** upstream work
   **When** starting this story
   **Then** prerequisites are satisfied: #1 Sending paths catalog tracer

## Boundaries

- Stay within epic `epic-catalogs-parameters` scope.
- Prefer extending existing packages over new layers.


## Dependencies

- Story #1: Sending paths catalog tracer (same epic)

## Open items (code-validated 2026-12-01)

_Status: `done`_

- None validated against current code (no deferred gaps recorded)

### Evidence

- Prior status from plan: done
## References

- parent — `_bmad-output/initiative-java-list-mailer/tickets/epic-catalogs-parameters/`
- tickets — `tickets.toml` entry id 5
