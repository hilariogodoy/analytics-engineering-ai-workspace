# /feedback — Record EOD Progress Update

Activates: `workspace-pilot`

Usage: `/feedback <natural language update>`
Example: `/feedback Finished TASK-20260101-PM-001, deferred the Tableau report, still waiting on TASK-20260101-EMAIL-003`

## Read First
1. `state/workspace-pilot/pending_tasks.json`

## Execute: FEEDBACK skill

Follow the FEEDBACK protocol in `agents/workspace-pilot/skills.md` exactly:

1. Parse the natural language update:
   - Extract: completed items, deferred items, blocked items, notes
2. Match to tasks in `pending_tasks.json` by ID or title similarity
   - IF no match found → ask user to clarify (never guess)
3. Update matched tasks:
   - Completed → `status: "completed"`, update `updated_at`
   - Deferred → `status: "deferred"`, update `updated_at`
   - Blocked → append blocker note to `context`, keep `status: "open"`
4. Append entry to `state/workspace-pilot/feedback_log.json`:
   ```json
   {
     "date": "YYYY-MM-DD",
     "completed": ["TASK-ID", "..."],
     "deferred": ["TASK-ID", "..."],
     "open_carried_forward": <count>,
     "notes": "<verbatim user update>"
   }
   ```
5. Write EOD snapshot to `state/workspace-pilot/runs/YYYY-MM-DD_eod.md`
6. Confirm back to user: what was marked done, deferred, and carried forward

## Rules
- Never delete tasks
- Never modify `created_at`
- Never infer matches — ask if uncertain
