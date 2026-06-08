# Verification Guide

Executable verification patterns for analytics tasks.
Every task in `active_task.json` must have a `verification_command` set before work begins,
and `evidence` recorded after verification passes.

---

## dbt Model Build

```bash
# Build model + all downstream, run all tests
dbt build --select <model_name>+

# Tests only (faster iteration)
dbt test --select <model_name>

# Build with full-refresh (for incremental models)
dbt build --select <model_name> --full-refresh
```

**Evidence format:**
```
dbt build --select <model_name>+
Completed successfully.
Pass: 12  Warn: 0  Error: 0  Skip: 0  Total: 12
```

---

## Metric Discrepancy Investigation

```sql
-- Compare metric values across two model versions or date ranges
SELECT
    grain_key,
    source_a.metric_value        AS value_a,
    source_b.metric_value        AS value_b,
    source_a.metric_value
      - source_b.metric_value    AS delta,
    ABS(source_a.metric_value
      - source_b.metric_value)
      / NULLIF(source_b.metric_value, 0) AS pct_diff
FROM <model_a> AS source_a
JOIN <model_b> AS source_b
  ON source_a.grain_key = source_b.grain_key
WHERE <date_filter>
ORDER BY ABS(delta) DESC
LIMIT 100;
```

**Acceptance criteria:** delta = 0 for all rows, or documented exception with root cause.

---

## Row Count Spot-Check

```sql
-- Verify row counts match expected grain
SELECT
    COUNT(*)                     AS total_rows,
    COUNT(DISTINCT grain_key)    AS distinct_keys,
    MIN(date_column)             AS min_date,
    MAX(date_column)             AS max_date
FROM <model_name>
WHERE <optional_filter>;
```

**Expected:** `total_rows = distinct_keys` (no duplicates at grain level).

---

## Data Freshness Check

```sql
-- Verify model has loaded data within expected window
SELECT MAX(updated_at) AS last_loaded
FROM <model_name>;
-- Expected: within last 24h (or whatever your SLA is)
```

---

## Performance Optimization

Capture before/after metrics:

```sql
-- Run in Snowflake query history or via RESULT_SCAN
SELECT
    query_id,
    total_elapsed_time / 1000    AS elapsed_seconds,
    bytes_scanned / 1e9          AS gb_scanned,
    credits_used_cloud_services  AS credits
FROM TABLE(INFORMATION_SCHEMA.QUERY_HISTORY())
WHERE query_text ILIKE '%<model_name>%'
ORDER BY start_time DESC
LIMIT 5;
```

**Target:** ≥20% reduction in `elapsed_seconds` or `gb_scanned`.

**Evidence format:**
```
Before: 45s, 12.3 GB scanned
After:  18s,  4.1 GB scanned
Improvement: 60% time reduction, 67% scan reduction
```

---

## Schema.yml Completeness Check

```bash
# Verify all models in a directory have descriptions
dbt docs generate --select <path_or_model>+
# Then check catalog.json for missing descriptions
```

Minimum required per model:
- Model-level `description` in schema.yml
- `not_null` + `unique` tests on primary key column
