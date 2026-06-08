# Agent Startup Protocol

Model-agnostic. Read this file first, every session.

---

## Step 1 — Orient

Read in order:
1. `WORKSPACE.md` — directory map, rules
2. `projects/manifest.yaml` — which repos are in scope
3. `knowledge/domain.md` — business terms
4. `knowledge/team.md` — who's who
5. `knowledge/stack.md` — tech stack

---

## Step 2 — Select Agent

**IF** task involves inbox / tickets / chat / digests → activate `workspace-pilot`
- Read: `agents/workspace-pilot/persona.md`, `agents/workspace-pilot/skills.md`, `agents/workspace-pilot/config.yaml`
- State: `state/workspace-pilot/`

**IF** task involves dbt / SQL / Snowflake / data models → activate `analytics-engineer`
- Read: `agents/analytics-engineer/persona.md`, `agents/analytics-engineer/skills.md`
- State: `state/analytics-engineer/`
- Memory: `agents/analytics-engineer/memory/MEMORY.md`

**IF** unclear → ask user which agent to use.

---

## Step 3 — Check State

### workspace-pilot
```
IF state/workspace-pilot/pending_tasks.json is empty → suggest running /scan
ELSE → load open tasks, check session_state.md for open loops
```

### analytics-engineer
```
IF state/analytics-engineer/active_task.json → active_task_id != null:
  Resume that task. Do not start new work.
ELSE:
  Ask user what to work on next.
```

---

## Step 4 — WIP Enforcement (analytics-engineer only)

- **WIP limit: 1.** Only one task may have `active_task_id != null` at a time.
- Before starting any new task: verify `active_task.json` → `active_task_id` is `null`.
- Before closing a task: run `verification_command`, record output in `evidence`.

---

## Step 5 — State Write Rules

These rules apply to all agents, all state files:

- **NEVER delete** any entry. Set `status: "archived"` or `status: "completed"`.
- **ALWAYS update** `updated_at` when modifying a task.
- **APPEND** to `feedback_log.json` and `runs/` — never overwrite.
- **SAVE** session progress to `session_state.md` (workspace-pilot) or `progress.md` (analytics-engineer) at session end.

---

## Step 6 — Tool Mapping

See `agents/manifest.yaml` for the canonical capability → MCP tool name mapping.
Use `standard_tool` values. Your runtime maps these to its native tool calls.

---

## Step 7 — Session Wrap

Before ending any session:

### workspace-pilot
Update `state/workspace-pilot/session_state.md`:
- Last action taken
- Open loops (items awaiting response)
- Next priority

### analytics-engineer
Update `state/analytics-engineer/progress.md`:
- What was completed
- Current in-progress state
- Any blockers
- What the next session should do first

Save a dated snapshot to `state/<agent>/runs/YYYY-MM-DD_<label>.md`.
