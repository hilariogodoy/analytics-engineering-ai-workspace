# Tech Stack Reference

---

## dbt Cloud (Primary — Required)

**Environments:**
- `Production` — runs on merge to main; full-refresh weekly, incremental nightly
- `CI` — runs on PR open; `dbt build --select state:modified+`
- `[YOUR_CUSTOM_ENV]` — [description, e.g. ad-hoc runs, staging]

**Key model layers:**
```
models/staging/      → stg_  — clean raw source tables
models/intermediate/ → int_  — business logic, joins
models/marts/        → fct_ / dim_ — consumption-ready
```

**Conventions:**
- Primary keys: `<model_name>_id` (surrogate via `dbt_utils.generate_surrogate_key`)
- Timestamps: UTC, suffixed `_at` (event) or `_date` (calendar)
- Boolean columns: prefixed `is_` or `has_`

**CI failures:** ping [TEAM_LEAD] or check `knowledge/playbooks/dbt_failure.md`

---

## Snowflake (Primary — Required)

**Databases:**
- `[STAGING_DB]` — raw/staged data
- `[INTERMEDIATE_DB]` — intermediate models
- `[ANALYTICS_DB]` — consumption layer

**Dev databases:** prefixed with your name or `DEV_` (configured in `.env`)

**Query optimization targets:**
- Clustering on high-cardinality date/ID columns
- Avoid SELECT * in production models
- Use `LIMIT` when exploring — full scans are expensive

---

## [OPTIONAL] Tableau

- Used for: [YOUR_TABLEAU_DASHBOARDS]
- Refresh failures → check `knowledge/playbooks/tableau_failure.md`
- Extract failures may cascade from Snowflake model failures

---

## [OPTIONAL] Fivetran

- Used for: syncing raw data from [YOUR_SOURCES] into Snowflake
- Connectors may auto-disable after repeated failures
- Failures → check `knowledge/playbooks/fivetran_failure.md`

---

## [OPTIONAL] Parabola / Custom Pipeline

- Used for: [YOUR_PIPELINE_PURPOSE]
- Failures often correlate with upstream dbt model failures
- Failures → check `knowledge/playbooks/pipeline_failure.md`

---

## GitHub

- Repo: `[YOUR_ORG]/[YOUR_REPO]`
- Branch strategy: feature branches → PR → main
- Required reviewers: [REVIEWER_HANDLE]
- CI: runs `dbt build --select state:modified+` on PR

---

## [YOUR_PM_TOOL] (Jira / Linear / Asana)

- Project key: `[YOUR_PROJECT_KEY]`
- Workflow: Backlog → In Progress → In Review → Done
- Ticket format: `[YOUR_PROJECT_KEY]-NNN`

---

## [YOUR_CHAT_TOOL] (Slack / Teams)

- Team channel: `[YOUR_TEAM_CHANNEL]`
- Alerts channel: `[YOUR_ALERTS_CHANNEL]`
- Oncall handle: `[ONCALL_HANDLE]`
