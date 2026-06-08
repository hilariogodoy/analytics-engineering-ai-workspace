# Playbook: Fivetran Connector Failure

## Step 1 — Identify Disabled Connector

- Check Fivetran dashboard for connectors with `paused` or `broken` status.
- Check [YOUR_ALERTS_CHANNEL] for Fivetran failure notifications.
- Note: Fivetran auto-disables connectors after repeated authentication failures.

## Step 2 — Assess Impact

```
IF connector feeds a staging model:
  → check if dbt models downstream are failing
  → run: dbt ls --select source:<source_name>+
IF connector has been paused >24h:
  → assess data freshness impact on dashboards
```

## Step 3 — Determine Root Cause

| Failure type | Likely cause | Resolution |
|---|---|---|
| Auth failure / credentials expired | API token or OAuth expired | Rotate credentials in Fivetran connector settings |
| Auto-disabled after N failures | Repeated sync errors | Re-enable + investigate root error in sync logs |
| Schema change | Source table columns added/removed | Update connector schema mapping |
| Rate limiting | Too many API requests | Reduce sync frequency or contact source API support |
| Source system downtime | Source API / DB unavailable | Wait for source recovery; re-sync manually |

## Step 4 — Re-enable (if appropriate)

```
BEFORE re-enabling:
  IF connector is actively used by production models → re-enable
  IF connector is unused (no downstream dbt refs) → leave paused, flag for cleanup
  IF root cause is unresolved → fix first, then re-enable
```

Re-enable steps:
1. Fix root cause (rotate credentials, resolve schema, etc.)
2. Re-enable connector in Fivetran dashboard
3. Trigger manual sync
4. Verify rows are loading (`SELECT COUNT(*) FROM <raw_table> WHERE _fivetran_synced > <yesterday>`)
5. Run `dbt build --select source:<source_name>+` to rebuild downstream models

## Step 5 — Communicate

If stakeholders are affected:
```
[Fivetran Alert] <connector_name> connector was paused
- Duration: <X hours>
- Cause: <one-line cause>
- Status: re-enabled / investigating
- Data gap: <date range affected>
- Action: running dbt to backfill affected models
```
