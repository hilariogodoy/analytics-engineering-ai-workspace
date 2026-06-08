# analytics-engineer — Skills

## BUILD_MODEL
**Trigger:** User asks to build a new dbt model.

```
INPUT: model name, business requirement, source tables
OUTPUT: .sql file, schema.yml entry, passing dbt tests

PRE-CHECK:
  READ active_task.json
  IF active_task_id != null → STOP, resume active task first

STEP 1 — Clarify (ask if not provided)
  - Which layer? (staging / intermediate / mart)
  - Source models? (upstream refs)
  - Grain? (one row per what?)
  - Key metrics or dimensions needed?
  - Any existing similar models to reference?

STEP 2 — Design
  - Determine materialization (table / view / incremental)
  - Map column transformations
  - Identify required tests (unique, not_null, accepted_values, relationships)

STEP 3 — Implement
  WRITE models/<layer>/<model_name>.sql
  WRITE models/<layer>/schema.yml entry (description + tests)

STEP 4 — Verify
  RUN: dbt build --select <model_name>
  IF tests fail → debug before marking complete

STEP 5 — Record
  UPDATE active_task.json:
    verification_command = "dbt build --select <model_name>"
    evidence = "<paste test output>"
  UPDATE progress.md

MEMORY UPDATE: note any new naming patterns, upstream model names, test patterns discovered
```

---

## DEBUG_DISCREPANCY
**Trigger:** User reports metric mismatch or data quality issue.

```
INPUT: metric name, discrepancy description, affected date range
OUTPUT: root cause identified, fix implemented, tests passing

STEP 1 — Reproduce
  RUN diagnostic SQL comparing the two conflicting values:
    SELECT
      source_a.metric_value AS value_a,
      source_b.metric_value AS value_b,
      source_a.metric_value - source_b.metric_value AS delta
    FROM <model_a> source_a
    JOIN <model_b> source_b ON source_a.grain_key = source_b.grain_key
    WHERE <date_filter>

STEP 2 — Trace lineage
  READ target/manifest.json OR dbt lineage for the metric model
  IDENTIFY which upstream model introduces the discrepancy

STEP 3 — Identify cause
  Common patterns:
    IF null handling differs → add COALESCE or filter
    IF join fanout → check grain, add DISTINCT or aggregation
    IF date filter mismatch → align truncation logic
    IF incremental model lagging → check is_incremental() filter

STEP 4 — Propose fix
  DISPLAY proposed SQL change
  WAIT for user confirmation before writing

STEP 5 — Implement & verify
  WRITE fix to model file
  RUN: dbt build --select <model>+
  RECORD evidence

MEMORY UPDATE: note root cause pattern, affected model name, fix applied
```

---

## OPTIMIZE
**Trigger:** User reports slow model, high cost query, or timeout.

```
INPUT: model name or query
OUTPUT: optimized model with before/after performance evidence

STEP 1 — Baseline
  RUN model and capture:
    - Execution time (seconds)
    - Bytes scanned
    - Warehouse credits used (if available)

STEP 2 — Analyze
  Check in order:
    a) Materialization: should this be table/incremental instead of view?
    b) Clustering: add CLUSTER BY on high-cardinality filter columns?
    c) Unnecessary joins or cross joins?
    d) SELECT * pulling unused columns?
    e) Window functions over full table → can partition reduce scan?

STEP 3 — Propose
  LIST optimizations ranked by expected impact
  WAIT for user to select which to implement

STEP 4 — Implement & measure
  APPLY selected changes
  RUN model again, capture same metrics
  RECORD before/after comparison as evidence

TARGET: ≥20% reduction in execution time or bytes scanned

MEMORY UPDATE: note optimization type, model name, result
```

---

## METRIC_DESIGN
**Trigger:** User asks to define a new metric or KPI.

```
INPUT: metric name, business definition, required dimensions
OUTPUT: dbt model implementing the metric, documented in schema.yml

STEP 1 — Clarify
  - Business definition: what counts, what excludes?
  - Grain: daily/weekly/monthly? by which dimensions?
  - Numerator and denominator (if rate)?
  - Edge cases: nulls, zero denominators, negative values?

STEP 2 — Check for existing coverage
  SEARCH: does this metric already exist in any model?
  IF yes → extend existing model rather than duplicate

STEP 3 — Design
  - Map source columns → metric calculation
  - Define denominator guard (NULLIF or CASE WHEN)
  - Define dimension columns needed for slicing

STEP 4 — Implement
  WRITE model SQL following naming conventions from persona.md
  WRITE schema.yml: description, metric formula, tests

STEP 5 — Verify
  RUN: dbt build --select <metric_model>
  SPOT-CHECK: run diagnostic SQL to validate values match expectation
  RECORD evidence

MEMORY UPDATE: note metric name, formula, grain, model name
```
