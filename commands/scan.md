# /scan — Pull & Triage Inbox

Activates: `workspace-pilot`

## Read First
1. `agents/workspace-pilot/persona.md`
2. `agents/workspace-pilot/skills.md`
3. `agents/workspace-pilot/config.yaml`
4. `knowledge/domain.md`
5. `knowledge/team.md`
6. `state/workspace-pilot/pending_tasks.json`
7. `state/workspace-pilot/proposed_solutions.md`

## Execute: SCAN skill

Follow the SCAN protocol in `agents/workspace-pilot/skills.md` exactly:

1. Pull email using `config.yaml` → `integrations.email` settings
2. Pull PM tickets using `config.yaml` → `integrations.pm` settings
3. Pull chat using `config.yaml` → `integrations.chat` settings
4. Deduplicate against existing tasks in `pending_tasks.json`
5. Score priority using persona.md priority framework + domain boost rules
6. Append new tasks to `state/workspace-pilot/pending_tasks.json`
7. Write snapshot to `state/workspace-pilot/runs/YYYY-MM-DD_scan.md`
8. Auto-run DIGEST (render to screen)

## Critical Rules
- Never delete any entry from `pending_tasks.json`
- Always update `updated_at` when modifying an existing task
- Propose before acting on any irreversible step
- If a task already exists with the same `source_id` → skip (do not duplicate)
