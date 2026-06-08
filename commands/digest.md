# /digest — Render Prioritized Task List

Activates: `workspace-pilot`

## Read First
1. `state/workspace-pilot/pending_tasks.json`
2. `state/workspace-pilot/proposed_solutions.md`
3. `knowledge/team.md`

## Execute: DIGEST skill

Follow the DIGEST protocol in `agents/workspace-pilot/skills.md` exactly:

1. Load all tasks where `status` IN `["open", "active"]`
2. Sort: `priority ASC`, then `updated_at DESC`
3. Group by workstream: `dev`, `admin`, `comms`, `other`
4. Render using the digest template (see skills.md)
5. Omit empty workstream sections
6. Include `/solve TASK-ID` CTAs for top 3 items
7. Save snapshot to `state/workspace-pilot/runs/YYYY-MM-DD_digest.md`

## Output Template

```
## Daily Digest — [DATE]

### Top 3 Focus Items
1. [P?] TASK-ID — Title
2. [P?] TASK-ID — Title
3. [P?] TASK-ID — Title

### Dev
- [P?] TASK-ID — Title (brief context)

### Admin / Comms
- [P?] TASK-ID — Title (brief context)

Run `/solve TASK-ID` to execute any item.
```

## Optional: Send to Chat
If user confirms → send digest to `[YOUR_SLACK_CHANNEL_ID]` via `mcp__chat__send_message`.
