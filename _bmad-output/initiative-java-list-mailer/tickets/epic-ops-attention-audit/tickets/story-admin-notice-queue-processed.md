---
id: 12
type: story
title: "Admin notice Queue Processed"
parent: epic-ops-attention-audit
covers: []
after: [8]
hitl: false
risk: medium
refined: true
status: done
---

# Admin notice Queue Processed

## Description

When a send-queue drain run finds pending work, email every **enabled Admin** with **Receive Notification Emails** on, via the Notice Sending Path.

**Subject:** `Queue Processed`

**Body:** start date-time, finish date-time, per-campaign emails sent, per-campaign emails errored (SMTP/runtime failures), messages/hour = total sent ÷ run duration in hours.

## Requirements

1. **Given** pending queue rows at the start of a batch  
   **When** the batch finishes  
   **Then** each enabled Admin with Receive Notification Emails on receives the notice (Notice path)  
   **And** empty ticks (no pending) send nothing

2. **Given** Notice Sending Path is unset  
   **When** a batch would notify  
   **Then** skip without failing the send run

## Boundaries

- In: scheduled/manual queue drain via `processPendingBatch`  
- Out: test send; changing Attention UI

## Dependencies

- Story #8: Queue Sending Log (same epic)



## Open items (code-validated 2026-12-01)

_Status: `done`_ (refined from explore-agent code check)

- None validated against current code (no deferred gaps recorded)

### Evidence

- mailer/src/main/java/com/listmailer/campaigns/CampaignSendService.java — notifyQueueProcessed + Queue Processed
- mailer/src/main/java/com/listmailer/noticemail/AdminNoticeMail.java — receive_notification_emails filter
- mailer/src/test/java/com/listmailer/campaigns/CampaignSendServiceTest.java — verifies notice
