# Playbook: New Project Management Ticket Assignment

Applies to Jira, Linear, Asana, or any PM tool when a ticket is assigned to you.

## Step 1 — Read the Ticket

- Open the ticket fully: title, description, acceptance criteria, attachments.
- Note: reporter, priority, due date (if set), linked tickets.

## Step 2 — Assess Clarity

```
IF ticket is clear (requirements defined, acceptance criteria present):
  → proceed to Step 3
IF ticket is unclear (vague description, missing requirements):
  → ask clarifying questions in a ticket comment before starting
  → tag the reporter: "[REPORTER] — can you clarify X?"
  → move ticket to "Needs Clarification" status
```

## Step 3 — Acknowledge

Within **1 business day** of assignment:

1. Post a comment on the ticket:
   > "Acknowledged. I'll review and provide an ETA by [DATE]."
2. Set a due date if one was not set.
3. If starting immediately: move to **In Progress**.
4. If queuing: move to **Backlog** or leave in **To Do** with a comment.

## Step 4 — Prioritize

Map the ticket to your priority framework (`knowledge/domain.md`):

- P1/P2: start today
- P3: start this week
- P4: add to backlog, acknowledge when you'll get to it
- P5: decline or archive with explanation

## Step 5 — Execute

When starting work:
1. Move ticket to **In Progress**.
2. Create a feature branch: `[YOUR_PROJECT_KEY]-NNN-brief-description`
3. Record in `state/analytics-engineer/active_task.json` (if analytics work).

When completing work:
1. Move ticket to **In Review** when PR is open.
2. Post PR link in ticket comment.
3. Move to **Done** when merged and verified.

## Communication Notes

- Reply to ticket comments within 1 business day.
- For blockers: comment in ticket + ping reporter in chat with ticket link.
- For overdue tickets: proactively update with new ETA before the original due date passes.
