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
status: built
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

_Status: `built`_

- Admin notice email for Campaign Queued may be incomplete

### Evidence

- Admin notice stories clustered; verify each template/trigger
