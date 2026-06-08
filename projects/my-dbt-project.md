# Project: My dbt Project

**Repo:** `[YOUR_ORG]/[YOUR_REPO_NAME]`
**Local path:** `../repos/[YOUR_REPO_NAME]`
**Agent:** `analytics-engineer`

---

## Purpose

[Describe what this dbt project models and what it powers — e.g., "Analytics models for [YOUR_DATA_DOMAIN], powering dashboards and downstream data apps."]

---

## Model Architecture

```
models/staging/      → stg_   — clean raw sources
models/intermediate/ → int_   — business logic, joins
models/marts/        → fct_ / dim_ — consumption-ready
```

Customize this section to reflect your actual layer structure.

---

## Key Models

| Model | Layer | Description |
|---|---|---|
| `stg_[source]__[entity]` | staging | [Description] |
| `int_[domain]__[entity]` | intermediate | [Description] |
| `fct_[entity]` | mart | [Description] |

---

## Common Commands

```bash
cd ../repos/[YOUR_REPO_NAME]

# Install packages
dbt deps

# Build all models
dbt run

# Build + test a specific model
dbt build --select <model_name>

# Run tests only
dbt test --select <model_name>

# Build a model and all downstream
dbt build --select <model_name>+

# Lint SQL
sqlfluff fix -f --ignore parsing ./models
```

---

## Guardrails

- Do not place AI workspace files inside this repo directory.
- Do not modify staging/source models unless explicitly instructed.
- Do not duplicate metric definitions — check existing models first.
- Do not hardcode business logic values — use ref tables or dbt vars.
- All changes must pass `dbt build --select <model>+` before PR.
