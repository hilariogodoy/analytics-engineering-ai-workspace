# Playbook: Data Pipeline Failure

Applies to custom pipelines, Parabola flows, Zapier workflows, or any non-Fivetran ETL.

## Step 1 — Identify Failing Pipeline

- Check pipeline monitoring tool or alerts channel for failure notification.
- Note: pipeline name, failing step, error message, time of failure.

## Step 2 — Determine Upstream Dependency

```
IF pipeline reads from a dbt model:
  → check if that dbt model ran successfully today
  → run: dbt build --select <upstream_model>
  → IF dbt model failed → fix dbt first (see dbt_failure.md)
IF pipeline reads from a raw source:
  → check Fivetran or source system for data freshness
  → IF source is stale → see fivetran_failure.md
```

## Step 3 — Isolate Failing Step

1. Open the pipeline editor/logs.
2. Identify the exact step that errors — input step, transform step, or output step?
3. Check for:
   - Schema mismatch (column added/removed upstream)
   - Empty input (upstream returned 0 rows)
   - API auth failure (credentials expired)
   - Output destination unavailable (e.g., Google Sheets quota, webhook timeout)

## Step 4 — Resolve or Escalate

```
IF cause is schema change:
  → update pipeline step to match new schema
IF cause is upstream dbt failure:
  → fix dbt, re-run pipeline manually after models pass
IF cause is auth:
  → rotate credentials, re-test pipeline
IF cause is unknown or unresolvable:
  → escalate to [TEAM_LEAD]
  → communicate in [YOUR_ALERTS_CHANNEL] with status
```

## Step 5 — Re-run & Verify

1. Fix the root cause.
2. Re-run the pipeline manually from the failing step (or full run if state is unclear).
3. Verify output: check destination (spreadsheet, database table, webhook) for expected rows.
4. Confirm downstream consumers (dashboards, reports) are receiving fresh data.

## Step 6 — Communicate

```
[Pipeline Alert] <pipeline_name> failed
- Step: <failing step>
- Cause: <one-line cause>
- Status: fixed / investigating
- Data gap: <time range affected, if any>
```
