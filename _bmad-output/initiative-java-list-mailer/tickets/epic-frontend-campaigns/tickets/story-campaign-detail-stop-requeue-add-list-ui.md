---
id: 2
type: story
title: "Campaign detail Stop Requeue Add List UI"
parent: epic-frontend-campaigns
covers: [R2]
after: [1]
hitl: false
risk: medium
refined: true
status: built
---

# Campaign detail Stop Requeue Add List UI

## Description

Campaign detail: status badge, sent/open stats as API returns, **Stop**, **Requeue**, **Add List**. Finished Requeue disabled until a new List is attached; helper explains new-list-only behavior.

## Requirements

1. **Stop**
   **Given** Campaign in Draft, Queued, or Sending
   **When** operator Stops
   **Then** status becomes Stopped via API
   **And** Stop hidden/disabled on Finished/Stopped

2. **Requeue from Stopped**
   **Given** Stopped Campaign
   **When** Requeue
   **Then** API requeue runs and status updates

3. **Finished Add List gate**
   **Given** Finished Campaign
   **When** Requeue before Add List
   **Then** control is disabled with helper text
   **When** operator Adds a List then Requeues
   **Then** both API calls succeed and UI reflects Queued/Sending/Finished progression

4. **Stats**
   **Given** detail view
   **When** opens/sent counts exist on API
   **Then** they display without inventing metrics

## Boundaries

- No queue algorithm changes.
- Out: per-recipient queue browser (unless API already exposes and is trivial).


## Dependencies

- Story #1: Campaigns index and status filter UI (same epic)


## Open items (code-validated 2026-12-01)

_Status: `built`_ (refined from explore-agent code check)

- No UI gate/helper disabling Requeue on Finished until a new list is attached (API enforces; errors only on click)
- fieldHelp.addList does not explain Finished requeue new-list-only behavior

### Evidence

- mailer/frontend/src/CampaignPages.jsx — Stop/Requeue/Add List, sent/open stats from API
- mailer/src/main/java/com/listmailer/campaigns/CampaignsController.java — stop/requeue/add-list endpoints
- mailer/src/main/java/com/listmailer/campaigns/CampaignSendService.java — Finished requeue needs added list

## References

- parent — epic-frontend-campaigns.md
- ux — EXPERIENCE Flow 4

## Notes

- Decision: 2026-10-26 — Frontend Campaigns epic.
