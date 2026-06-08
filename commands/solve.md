# /solve — Execute a Specific Task

Activates: `workspace-pilot`

Usage: `/solve TASK-ID`

## Read First
1. `state/workspace-pilot/pending_tasks.json` (load the target task)
2. `state/workspace-pilot/proposed_solutions.md` (check for existing plan)
3. `knowledge/team.md` (for stakeholder context)
4. Relevant playbook from `knowledge/playbooks/` (if applicable)

## Execute: SOLVE skill

Follow the SOLVE protocol in `agents/workspace-pilot/skills.md` exactly:

### Step 1 — Load task
- Read task by ID from `pending_tasks.json`
- Understand: title, context, workstream, priority

### Step 2 — State plan
- Display what you will do
- List every tool call you intend to make
- Identify any irreversible actions (send message, post comment, update ticket)
- **STOP and wait for explicit user confirmation** before any irreversible action

### Step 3 — Execute (approved steps only)
Tool calls available:
- `mcp__pm__add_comment` — post comment on PM ticket
- `mcp__pm__update_issue` — update ticket status/assignee
- `mcp__chat__send_message` — send message to channel or user
- `mcp__email__read_email` — gather additional context

### Step 4 — Update state
- SET `status: "active"` when starting execution
- SET `status: "completed"` when done
- RECORD evidence in task `evidence` field
- UPDATE `updated_at`

### Step 5 — Report
- Summarize what was done
- Note what was sent/posted
- List any remaining open items

## Rules
- Never send, post, or update without explicit user confirmation first
- Record the confirmation received in `proposed_solutions.md`
