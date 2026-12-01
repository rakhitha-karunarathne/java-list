---
id: 13
type: story
title: "Admin notice Bounces Processed"
parent: epic-ops-attention-audit
covers: []
after: [7]
hitl: false
risk: medium
refined: true
status: built
---

# Admin notice Bounces Processed

## Description

When a bounce **process** run disables at least one member, email every enabled Admin with Receive Notification Emails on.

**Subject:** `Bounces Processed`

**Body:** list of newly disabled member emails from that run.

## Requirements

1. **Given** process disables ≥1 member  
   **When** the run ends  
   **Then** Admins receive the email list

2. **Given** process disables nobody  
   **Then** no notice

## Boundaries

- In: `BounceProcessService.runProcess`  
- Out: poll/correlate-only runs

## Dependencies

- Story #7: Bounce Processing Log (same epic)


## Open items (code-validated 2026-12-01)

_Status: `built`_

- Admin notice email for Bounces Processed may be incomplete

### Evidence

- Admin notice stories clustered; verify each template/trigger
