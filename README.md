# Analytics Engineering AI Workspace

A model-agnostic AI control plane for analytics engineers. Clone it, configure it, and drop it next to your dbt project. Any LLM — local or cloud, 8B or frontier — reads the same instructions and maintains persistent state across sessions.

## What This Is

A structured workspace harness that gives AI agents five things they need to do real analytics work reliably:

| Subsystem | Purpose | Location |
|---|---|---|
| **Instructions** | Who the agents are, what they do, how they reason | `agents/`, `knowledge/` |
| **State** | Append-only task queue, session handoff, WIP gate | `state/` |
| **Verification** | Executable proof requirements before task closure | `harness/` |
| **Scope** | Project registry — which repos the agents touch | `projects/` |
| **Lifecycle** | Slash commands that drive session workflows | `commands/` |

## Agents

### `workspace-pilot`
Your AI chief-of-staff. Scans email, project management tickets, and chat. Scores and queues actionable work items. Runs digests and EOD wrap-ups. Proposes actions before executing anything irreversible.

### `analytics-engineer`
Your AI data engineer. Builds, debugs, and optimizes dbt models. One active task at a time (WIP=1 gate). Records verification evidence before closing tasks. Maintains persistent cross-session memory of patterns and decisions.

## Quick Start

```bash
# 1. Clone
git clone https://github.com/[YOUR_ORG]/ai-workspace.git
cd ai-workspace

# 2. Initialize state (safe to re-run, never overwrites)
bash init.sh

# 3. Fill in your config
#    - knowledge/domain.md    → your business domain
#    - knowledge/team.md      → your team
#    - knowledge/stack.md     → your tech stack
#    - projects/manifest.yaml → your repos
#    - agents/workspace-pilot/config.yaml → your integrations

# 4. Open in your AI tool of choice and start a session
#    The agent reads AGENTS.md → WORKSPACE.md → knowledge/ automatically
```

## Directory Structure

```
ai-workspace/
├── AGENTS.md              # Model-agnostic startup protocol (read first)
├── WORKSPACE.md           # Orientation map for agents
├── README.md              # This file
├── init.sh                # State scaffolding script
│
├── agents/                # Agent definitions (model-agnostic)
│   ├── manifest.yaml      # Capability → standard tool mapping
│   ├── workspace-pilot/   # Chief-of-staff agent
│   └── analytics-engineer/ # dbt/Snowflake engineer agent
│
├── commands/              # Slash command protocols
│   ├── scan.md            # Pull & triage inbox/tickets/chat
│   ├── digest.md          # Render prioritized task list
│   ├── feedback.md        # Record EOD progress update
│   ├── solve.md           # Execute a specific task
│   └── eod.md             # End-of-day wrap-up
│
├── knowledge/             # Shared context loaded at session start
│   ├── domain.md          # Business terms & priority framework
│   ├── team.md            # Team directory & comms norms
│   ├── stack.md           # Tech stack reference
│   └── playbooks/         # Failure triage protocols
│
├── projects/              # Registered work repositories
│   ├── manifest.yaml      # Source of truth for project paths
│   └── my-dbt-project.md  # Project-specific guidance
│
├── state/                 # Live task state (append-only)
│   ├── workspace-pilot/   # Task queue, session state, feedback log
│   └── analytics-engineer/ # Active task, progress log
│
├── harness/
│   └── verification-guide.md # Executable verification patterns
│
├── secrets/               # Credentials — DO NOT COMMIT
├── logs/                  # Runtime logs — gitignored
└── sandbox/               # Scratch space
```

## Design Principles

- **Append-only state**: tasks and logs are never deleted, only updated. Full audit trail.
- **WIP=1 enforcement**: analytics-engineer works one task at a time. Prevents context drift.
- **Verify before close**: every task requires an executable verification command and recorded evidence.
- **Model-agnostic**: no vendor-specific config. Any agent that can read markdown and call MCP-standard tools works.
- **Token-efficient**: instructions are concise bullet lists, not narrative prose. Small models (8B–16B) consume minimal context.

## Integrations

The workspace uses MCP-standard tool names. Configure your MCP server(s) and the agents map capabilities automatically via `agents/manifest.yaml`.

**Core (required for analytics-engineer):**
- Snowflake query execution
- File read/write
- dbt CLI

**Optional (for workspace-pilot):**
- Email (Gmail or equivalent)
- Project management (Jira, Linear, or equivalent)
- Chat (Slack or equivalent)

## License

MIT
