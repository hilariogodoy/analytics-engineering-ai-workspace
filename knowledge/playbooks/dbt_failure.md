# Playbook: dbt Run Failure

## Step 1 — Identify Environment

```
IF failure in Production:
  → HIGH urgency (P2 minimum)
  → notify [TEAM_LEAD] immediately
IF failure in CI (PR):
  → standard urgency (P3)
  → investigate before merging
IF failure in Dev/Custom:
  → low urgency (P4)
  → fix locally before pushing
```

## Step 2 — Assess Blast Radius

- Which models failed? Run `dbt ls --select result:error` or check run artifacts.
- Which downstream models depend on them? Run `dbt ls --select <model>+`
- Which dashboards/apps consume those models? Check `knowledge/stack.md`.

## Step 3 — Determine Cause

Check dbt Cloud run logs for the failing model. Common patterns:

| Error pattern | Likely cause | Resolution |
|---|---|---|
| `Object does not exist` | Upstream source table missing or renamed | Check source freshness; contact data platform owner |
| `Compilation error: Unknown ref` | Missing model reference or typo | Fix `{{ ref('...') }}` call |
| `column "X" does not exist` | Schema drift in source | Update staging model column list |
| `Unique test failed` | Duplicate rows introduced | Trace lineage, add dedup logic |
| `Not null test failed` | Null values in expected-non-null column | Add COALESCE or filter |
| `Timeout / warehouse suspend` | Query too large or warehouse too small | Optimize query or scale warehouse |
| `Test: accepted_values` | New enum value in source not in allowlist | Add value to accepted_values list |
| Repeated failures same model | Incremental model state corruption | Run `dbt run --full-refresh --select <model>` |

## Step 4 — Act

```
IF cause identified and fix is clear:
  → implement fix in dev branch
  → run: dbt build --select <failing_model>+
  → verify tests pass
  → open PR

IF cause unclear:
  → run: dbt debug
  → check source system for upstream changes
  → escalate to [TEAM_LEAD] if unresolved >30min

IF production outage (models consumed by dashboards):
  → communicate status in [YOUR_ALERTS_CHANNEL] within 15min
  → provide ETA when known
```

## Step 5 — Communicate

Message template for [YOUR_CHAT_TOOL]:
```
[dbt Alert] <model_name> failed in <environment>
- Cause: <one-line root cause>
- Impact: <dashboards/models affected>
- Status: <investigating / fix in progress / resolved>
- ETA: <time if known>
```
