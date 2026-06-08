# Playbook: Tableau Dashboard Failure

## Step 1 — Identify Failed Dashboard

- Check [YOUR_ALERTS_CHANNEL] for Tableau extract failure notifications.
- Check Tableau Server/Cloud → Jobs → Failed.
- Note: dashboard name, data source name, error message, time of failure.

## Step 2 — Determine Root Cause

| Error pattern | Likely cause | Resolution |
|---|---|---|
| Snowflake connection error | Credentials expired or network issue | Rotate Tableau Snowflake credentials; check warehouse status |
| `Table not found` / `View not found` | dbt model renamed or dropped | Identify which dbt model feeds this extract; check if model exists |
| Extract timeout | Query too large or warehouse too small | Optimize the Tableau data source SQL; scale warehouse |
| `Null value in required field` | Schema change in upstream dbt model | Add COALESCE to the affected column in dbt model |
| Tableau Server/Cloud outage | Tableau platform issue | Check Tableau status page; wait for resolution |

## Step 3 — Triage by Criticality

```
IF dashboard is consumed by executives or external stakeholders:
  → P2 — act today, communicate ETA
IF dashboard is consumed internally by analytics team:
  → P3 — fix within 1 business day
IF dashboard is low-traffic or deprecated:
  → P4 — fix when available; communicate to owner
```

## Step 4 — Fix and Verify

1. Fix the root cause (rotate credentials, rebuild dbt model, optimize query).
2. Trigger a manual extract refresh in Tableau.
3. Verify the extract completes successfully.
4. Spot-check dashboard for expected data freshness (date range, row counts).

## Step 5 — Communicate

```
[Tableau Alert] <dashboard_name> extract failed
- Cause: <one-line cause>
- Impact: <who is affected>
- Status: fixed / investigating
- Last successful refresh: <timestamp>
- Next refresh: <scheduled time or manual trigger note>
```

Notify [STAKEHOLDER] in [YOUR_CHAT_TOOL] if dashboard is stakeholder-facing.
