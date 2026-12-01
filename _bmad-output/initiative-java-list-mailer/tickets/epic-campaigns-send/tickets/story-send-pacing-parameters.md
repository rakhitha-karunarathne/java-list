---
id: 11
type: story
title: "Send pacing parameters"
parent: epic-campaigns-send
refined: true
status: done
---

# Send pacing parameters

## Description

Replace per-minute throttle with delay per email, batch size, batch duration, and a rolling hourly cap. All four are Parameters.

## Requirements

1. **Acceptance**
   **Given** the current codebase and epic context
   **When** this story is implemented
   **Then** the following holds: A full hour sends only the remaining room; a run stops at the duration even when the batch is not full.

2. **Dependencies**
   **Given** upstream work
   **When** starting this story
   **Then** prerequisites are satisfied: #6 Send-queue throttle and schedules

## Boundaries

- Stay within epic `epic-campaigns-send` scope.
- Prefer extending existing packages over new layers.


## Dependencies

- Story #6: Send-queue throttle and schedules (same epic)




## Open items (code-validated 2026-12-01)

_Status: `done`_ (refined from explore-agent code check)

- None validated against current code (no deferred gaps recorded)

### Evidence

- mailer/src/main/resources/db/migration/V26__send_pacing_parameters.sql — drops throttle.per.minute
- mailer/src/main/java/com/listmailer/campaigns/SendQueueProcessor.java — four pacing params
- mailer/src/test/java/com/listmailer/campaigns/SendLimitsTest.java — hourly cap math

## References

- parent — `_bmad-output/initiative-java-list-mailer/tickets/epic-campaigns-send/`
- tickets — `tickets.toml` entry id 11
