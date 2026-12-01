---
id: 14
type: story
title: "Admin notice Bounce(s) Received"
parent: epic-ops-attention-audit
covers: []
after: [7]
hitl: false
risk: medium
refined: true
status: done
---

# Admin notice Bounce(s) Received

## Description

When a bounce **fetch** run ingests at least one message, correlate those events, then email enabled Admins with Receive Notification Emails on — counts grouped by campaign (and an uncorrelated bucket).

**Subject:** `Bounce(s) Received`

## Requirements

1. **Given** ingest count > 0 for a poll run (due poll or single mailbox poll)  
   **When** fetch finishes  
   **Then** newly ingested events are correlated  
   **And** Admins get per-campaign counts (via send_queue → campaign)

2. **Given** ingest count = 0  
   **Then** no notice

## Boundaries

- In: `BouncePollService.pollDue` / `pollOne`  
- Out: process/disable notices (story 13)

## Dependencies

- Story #7: Bounce Processing Log (same epic)



## Open items (code-validated 2026-12-01)

_Status: `done`_ (refined from explore-agent code check)

- None validated against current code (no deferred gaps recorded)

### Evidence

- mailer/src/main/java/com/listmailer/bounce/BouncePollService.java — Bounce(s) Received notice
- mailer/src/test/java/com/listmailer/bounce/BouncePollServiceTest.java
- Empty ingest tick skips notice in test
