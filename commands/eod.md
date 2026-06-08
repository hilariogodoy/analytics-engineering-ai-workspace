# /eod — End-of-Day Wrap-Up

Activates: `workspace-pilot`

Combines FEEDBACK + session state update into a single EOD routine.

## Read First
1. `state/workspace-pilot/pending_tasks.json`
2. `state/workspace-pilot/session_state.md`

## Execute

### Step 1 — Collect feedback
Prompt the user:
> "What did you finish, defer, or get blocked on today?"

Process response using FEEDBACK skill (see `commands/feedback.md`).

### Step 2 — Update session state
Write to `state/workspace-pilot/session_state.md`:
```markdown
## Last Session
[DATE] — [brief summary of what was done]

## Current WIP
[Any task still in "active" status]

## Open Loops
[Items awaiting response from others]

## Next Priority
[Top 1-2 items for next session]
```

### Step 3 — EOD snapshot
Write `state/workspace-pilot/runs/YYYY-MM-DD_eod.md` containing:
- Tasks completed today
- Tasks deferred
- Open items carried forward (count + top 3)
- Any open loops or dependencies

### Step 4 — Summary to user
Render a brief EOD summary:
```
## EOD Wrap — [DATE]

Completed: N tasks
Deferred:  N tasks
Carried:   N open items

Top priority for tomorrow:
1. [P?] TASK-ID — Title
2. [P?] TASK-ID — Title
```
