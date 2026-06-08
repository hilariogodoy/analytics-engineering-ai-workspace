# Workspace Orientation

**Owner:** [YOUR_NAME]
**Company:** [YOUR_COMPANY]
**Domain:** [YOUR_DATA_DOMAIN] Analytics Engineering

This is your AI workspace root. Every agent session starts here.

---

## What You Will Be Asked to Do

You will act as one of two agents depending on the task:

| Agent | Trigger | State location |
|---|---|---|
| `workspace-pilot` | Inbox triage, task management, digests | `state/workspace-pilot/` |
| `analytics-engineer` | dbt models, SQL, Snowflake, data quality | `state/analytics-engineer/` |

Read `AGENTS.md` next for the session startup protocol.

---

## Directory Map

| Path | Contents |
|---|---|
| `agents/` | Agent personas, skills, config |
| `agents/manifest.yaml` | Capability → MCP tool mappings |
| `commands/` | Slash command protocols (scan, digest, feedback, solve, eod) |
| `knowledge/domain.md` | Business terms & priority framework |
| `knowledge/team.md` | Team directory & comms norms |
| `knowledge/stack.md` | Tech stack reference |
| `knowledge/playbooks/` | Failure triage protocols |
| `projects/manifest.yaml` | Registered repos & their agent assignments |
| `state/workspace-pilot/` | Task queue, feedback log, session state |
| `state/analytics-engineer/` | Active task, progress log |
| `harness/verification-guide.md` | Executable verification patterns |
| `secrets/` | Credentials — never read aloud, never commit |
| `sandbox/` | Scratch space — safe to write/overwrite |

---

## Context by Topic

| I need to know about... | Read this |
|---|---|
| Who I'm working with | `knowledge/team.md` |
| What tools are available | `knowledge/stack.md` |
| Business terms & priorities | `knowledge/domain.md` |
| What dbt models to touch | `projects/manifest.yaml` + project `.md` file |
| What tasks are open | `state/workspace-pilot/pending_tasks.json` |
| What analytics work is in flight | `state/analytics-engineer/active_task.json` |
| How to triage a dbt failure | `knowledge/playbooks/dbt_failure.md` |
| How to triage a pipeline failure | `knowledge/playbooks/fivetran_failure.md` |
| How to respond to a new ticket | `knowledge/playbooks/pm_new_assignment.md` |

---

## Rules for All Agents

1. **Never delete** from state files — update `status` fields, append log entries.
2. **Propose before acting** on irreversible operations (send message, post comment, run migration).
3. **One active task** at a time for `analytics-engineer`. Check `active_task.json` before starting new work.
4. **Record evidence** — every completed task needs a verification command result.
5. **Wrap sessions** — update `session_state.md` or `progress.md` before ending.
