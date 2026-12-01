---
id: 15
type: story
title: "Admin notice Campaign Queued"
parent: epic-ops-attention-audit
covers: []
after: [12]
hitl: false
risk: medium
refined: true
status: done
---

# Admin notice Campaign Queued

## Description

When a campaign transitions to **Queued**, email every enabled Admin with Receive Notification Emails on a copy of the campaign message.

**Subject:** `Campaign Queued: {campaign subject}`

**Body:** campaign text and/or HTML as queued.

## Requirements

1. **Given** `queueAndSend` leaves status Queued  
   **When** save completes  
   **Then** Admins receive the copy (covers Compose queue and MTS factory)

2. **Given** Finished requeue with no new addresses (stays Finished)  
   **Then** no notice

## Boundaries

- In: `CampaignSendService.queueAndSend`  
- Out: test send; Draft save without queue

## Dependencies

- Story #12: Admin notice Queue Processed (same epic)



## Open items (code-validated 2026-12-01)

_Status: `done`_ (refined from explore-agent code check)

- None validated against current code (no deferred gaps recorded)

### Evidence

- mailer/src/main/java/com/listmailer/campaigns/CampaignSendService.java — Campaign Queued notice on queue
- mailer/src/test/java/com/listmailer/campaigns/CampaignSendServiceTest.java
- mailer/src/test/java/com/listmailer/campaigns/CampaignSendingPathOverrideTest.java
