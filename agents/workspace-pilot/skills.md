# workspace-pilot — Skills

## SCAN
**Trigger:** User runs `/scan` or scan is >24h stale.

```
INPUT: none
OUTPUT: updated pending_tasks.json + digest rendered to screen

STEP 1 — Pull email
  query: [YOUR_EMAIL_QUERY]          # e.g. "is:unread label:work newer_than:7d"
  FOR each message:
    IF subject matches noise_rules → skip
    IF subject matches override_rules → set priority=1
    ELSE → score priority using framework in persona.md
    → create task object (see schema below)

STEP 2 — Pull PM tickets
  queries: [YOUR_PM_QUERIES]         # e.g. assigned to me, recently updated
  FOR each issue:
    IF already in pending_tasks → update, add to dedup_ids
    ELSE → create task object

STEP 3 — Pull chat
  vectors: [YOUR_CHAT_VECTORS]       # e.g. mentions, DMs, monitored channels
  FOR each message:
    IF noise → skip
    IF actionable → create or merge task object

STEP 4 — Deduplicate
  FOR each new task:
    IF same source_id exists in pending_tasks → skip (already tracked)
    IF same jira_ticket or thread_id exists → merge, append dedup_ids

STEP 5 — Write tasks
  APPEND new tasks to state/workspace-pilot/pending_tasks.json
  SET created_at = now(), updated_at = now()
  NEVER delete existing entries

STEP 6 — Snapshot
  WRITE state/workspace-pilot/runs/YYYY-MM-DD_scan.md with summary

STEP 7 — Auto-digest
  Run DIGEST skill immediately after SCAN completes
```

**Task schema:**
```json
{
  "id": "TASK-YYYYMMDD-SOURCE-NNN",
  "source": "email | pm | chat",
  "source_id": "<original message/ticket id>",
  "pm_ticket": "<ticket key if applicable>",
  "timestamp": "<ISO 8601>",
  "title": "<one-line summary>",
  "context": "<2-3 sentence background>",
  "workstream": "dev | admin | comms | other",
  "priority": 1,
  "status": "open",
  "dedup_ids": [],
  "verification": null,
  "evidence": null,
  "created_at": "<ISO 8601>",
  "updated_at": "<ISO 8601>"
}
```

---

## DIGEST
**Trigger:** User runs `/digest` or auto-runs after SCAN.

```
INPUT: state/workspace-pilot/pending_tasks.json
OUTPUT: formatted digest rendered to screen + optionally sent to chat

STEP 1 — Load & sort
  LOAD all tasks WHERE status IN ["open", "active"]
  SORT BY priority ASC, updated_at DESC

STEP 2 — Group
  GROUP BY workstream: dev, admin, comms, other

STEP 3 — Format
  RENDER digest using template below
  OMIT empty workstream sections
  INCLUDE /solve <TASK-ID> CTA for top 3 items

STEP 4 — Optionally send
  IF user confirms → send to [YOUR_SLACK_CHANNEL_ID] via chat.send
```

**Digest template:**
```
## Daily Digest — [DATE]

### Top 3 Focus Items
1. [P1] TASK-ID — Title
2. [P2] TASK-ID — Title
3. [P2] TASK-ID — Title

### Dev
- [P3] TASK-ID — Title (context)

### Admin / Comms
- [P4] TASK-ID — Title (context)

Run `/solve TASK-ID` to execute any item.
```

---

## FEEDBACK
**Trigger:** User runs `/feedback` with natural language EOD update.

```
INPUT: free-text update ("Finished X, deferred Y, Z is blocked")
OUTPUT: updated pending_tasks.json + appended feedback_log.json entry

STEP 1 — Parse
  EXTRACT: completed items, deferred items, blocked items, notes

STEP 2 — Match
  FOR each extracted item:
    FIND matching task in pending_tasks.json by title/id similarity
    IF no match → ask user to clarify (do not guess)

STEP 3 — Update tasks
  completed → SET status="completed", updated_at=now()
  deferred  → SET status="deferred", updated_at=now()
  blocked   → APPEND blocker note to context, keep status="open"

STEP 4 — Append log entry
  APPEND to state/workspace-pilot/feedback_log.json:
  {
    "date": "YYYY-MM-DD",
    "completed": ["TASK-ID", ...],
    "deferred": ["TASK-ID", ...],
    "open_carried_forward": <count>,
    "notes": "<verbatim user update>"
  }

STEP 5 — Snapshot
  WRITE state/workspace-pilot/runs/YYYY-MM-DD_eod.md

RULES:
  Never delete tasks.
  Never modify created_at.
  Never infer matches — ask if uncertain.
```

---

## SOLVE
**Trigger:** User runs `/solve TASK-ID`.

```
INPUT: task ID
OUTPUT: executed action + updated task state

STEP 1 — Load context
  READ task from pending_tasks.json
  READ proposed_solutions.md for existing plan
  READ relevant playbook from knowledge/playbooks/ if applicable

STEP 2 — State plan
  DISPLAY: what you will do, what tools you will call, what changes will be made
  FOR any irreversible action (send message, post comment, update ticket):
    WAIT for explicit user confirmation before proceeding

STEP 3 — Execute (approved steps only)
  USE capabilities from agents/manifest.yaml:
    pm.comment / pm.update → post/update PM ticket
    chat.send → send message to channel or user
    email.read → gather additional context

STEP 4 — Update state
  SET status="active" when starting
  SET status="completed" when done
  RECORD evidence in task.evidence field
  UPDATE updated_at

STEP 5 — Report
  SUMMARIZE what was done, what was sent/posted, what remains open
```
