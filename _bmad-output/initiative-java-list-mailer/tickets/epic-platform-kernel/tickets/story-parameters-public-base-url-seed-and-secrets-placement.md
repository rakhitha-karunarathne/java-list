---
id: 6
type: story
title: "Parameters Public base URL seed and secrets placement"
parent: epic-platform-kernel
covers: [R1, R7]
after: [4]
hitl: false
risk: medium
refined: true
status: done
---

# Parameters Public base URL seed and secrets placement

## Description

Parameters port seeds Public base URL; signing secrets and mailbox credentials only in env/secret file; HTTPS-only / Flexible unsupported documented; prod Compose shape without GreenMail documented.

## Requirements

1. **Acceptance**
   **Given** the current codebase and epic context
   **When** this story is implemented
   **Then** the following holds: Public base URL readable via Parameters port; docs state Flexible unsupported and secret placement; prod compose file/profile has no GreenMail.

2. **Dependencies**
   **Given** upstream work
   **When** starting this story
   **Then** prerequisites are satisfied: #4 Thin kernel ports GUID filter chains

## Boundaries

- Stay within epic `epic-platform-kernel` scope.
- Prefer extending existing packages over new layers.


## Dependencies

- Story #4: Thin kernel ports GUID filter chains (same epic)

## Open items (code-validated 2026-12-01)

_Status: `done`_

- None validated against current code (no deferred gaps recorded)

### Evidence

- Prior status from plan: done
## References

- parent — `_bmad-output/initiative-java-list-mailer/tickets/epic-platform-kernel/`
- tickets — `tickets.toml` entry id 6
