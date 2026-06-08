#!/usr/bin/env bash
# init.sh — Scaffold workspace state files
# Safe to re-run: never overwrites existing files.

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WP="$ROOT/state/workspace-pilot"
AE="$ROOT/state/analytics-engineer"

echo "========================================"
echo " Analytics Engineering AI Workspace"
echo " Initializing state..."
echo "========================================"

# ── Directories ──────────────────────────────────────────────────────────────
mkdir -p "$WP/runs" "$AE/runs"

# ── workspace-pilot: pending_tasks.json ──────────────────────────────────────
if [ ! -f "$WP/pending_tasks.json" ]; then
  cat > "$WP/pending_tasks.json" << 'EOF'
{
  "_schema": {
    "version": "1.0",
    "description": "Append-only task queue. Never delete entries; use status field.",
    "status_values": ["open", "active", "completed", "deferred", "archived"],
    "priority_values": [1, 2, 3, 4, 5],
    "workstream_values": ["dev", "admin", "comms", "other"]
  },
  "tasks": []
}
EOF
  echo "  ✓ Created $WP/pending_tasks.json"
else
  echo "  · Skipped $WP/pending_tasks.json (exists)"
fi

# ── workspace-pilot: feedback_log.json ───────────────────────────────────────
if [ ! -f "$WP/feedback_log.json" ]; then
  cat > "$WP/feedback_log.json" << 'EOF'
{
  "_schema": {
    "version": "1.0",
    "description": "Append-only EOD velocity log. Never delete entries.",
    "entry_fields": ["date", "completed", "deferred", "open_carried_forward", "notes"]
  },
  "entries": []
}
EOF
  echo "  ✓ Created $WP/feedback_log.json"
else
  echo "  · Skipped $WP/feedback_log.json (exists)"
fi

# ── workspace-pilot: session_state.md ────────────────────────────────────────
if [ ! -f "$WP/session_state.md" ]; then
  cat > "$WP/session_state.md" << 'EOF'
# Session State

## Last Session
_None_

## Current WIP
_None_

## Open Loops
_None_

## Next Priority
- Run /scan if last scan was >24 hours ago
- Check pending_tasks.json for open items
- Resume any open loops listed above
EOF
  echo "  ✓ Created $WP/session_state.md"
else
  echo "  · Skipped $WP/session_state.md (exists)"
fi

# ── workspace-pilot: proposed_solutions.md ───────────────────────────────────
if [ ! -f "$WP/proposed_solutions.md" ]; then
  cat > "$WP/proposed_solutions.md" << 'EOF'
# Proposed Solutions

Append proposed actions here before executing irreversible operations.
Format: `## TASK-ID — Title` followed by action plan and confirmation status.

---
EOF
  echo "  ✓ Created $WP/proposed_solutions.md"
else
  echo "  · Skipped $WP/proposed_solutions.md (exists)"
fi

# ── analytics-engineer: active_task.json ─────────────────────────────────────
if [ ! -f "$AE/active_task.json" ]; then
  cat > "$AE/active_task.json" << 'EOF'
{
  "_schema": {
    "version": "1.0",
    "description": "WIP=1 gate. Only one active task at a time. Clear when done.",
    "rules": [
      "Set active_task_id before starting any task.",
      "Record verification_command before beginning work.",
      "Record evidence after verification passes.",
      "Set active_task_id to null only after evidence is recorded."
    ]
  },
  "active_task_id": null,
  "task_description": null,
  "started_at": null,
  "verification_command": null,
  "evidence": null,
  "notes": null
}
EOF
  echo "  ✓ Created $AE/active_task.json"
else
  echo "  · Skipped $AE/active_task.json (exists)"
fi

# ── analytics-engineer: progress.md ──────────────────────────────────────────
if [ ! -f "$AE/progress.md" ]; then
  cat > "$AE/progress.md" << 'EOF'
# Analytics Engineer — Progress Log

## Active Task
_None_

## Completed This Session
_None_

## In Progress
_None_

## Blockers
_None_

## Next Session Should
1. Read this file
2. Check active_task.json
3. Re-read relevant dbt models before modifying

---

## Session Log

<!-- Append dated entries below. Format: ### YYYY-MM-DD -->
EOF
  echo "  ✓ Created $AE/progress.md"
else
  echo "  · Skipped $AE/progress.md (exists)"
fi

# ── Done ──────────────────────────────────────────────────────────────────────
echo ""
echo "========================================"
echo " ✓ Workspace ready."
echo "   Next: fill in knowledge/ and projects/"
echo "   then open in your AI tool of choice."
echo "========================================"
