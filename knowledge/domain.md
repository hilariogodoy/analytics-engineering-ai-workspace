# Domain Knowledge

**Company:** [YOUR_COMPANY]
**Data Domain:** [YOUR_DATA_DOMAIN]

Fill in this file with your business context. The agent reads it at session start.

---

## Business Overview

[YOUR_COMPANY] is a **[DESCRIBE YOUR BUSINESS]** company. The analytics team owns data models that power **[DESCRIBE PRIMARY USE CASES: e.g., operational dashboards, stakeholder reports, forecasting]**.

---

## Key Business Terms

<!-- Add your domain-specific terminology here. Example format below. -->

| Term | Definition |
|---|---|
| `[TERM_1]` | [Definition] |
| `[TERM_2]` | [Definition] |
| `[TERM_3]` | [Definition] |

**Example entries (replace with your own):**
| Term | Definition |
|---|---|
| `OTD` | On-Time Delivery — shipment delivered within the promised window |
| `SLA` | Service Level Agreement — contracted delivery timeframe per carrier |
| `ARR` | Annual Recurring Revenue — subscription revenue annualized |
| `CAC` | Customer Acquisition Cost — total sales + marketing spend / new customers |

---

## Priority Framework

```
P1 — Production system down or data quality breach → act now
P2 — Stakeholder-blocking or deadline at risk → act today
P3 — Active project work, in-flight requests → act this week
P4 — Informational, low-urgency backlog → queue for later
P5 — Noise / FYI / automated notifications → ignore or archive
```

**Domain boosts (customize for your context):**
- +1 priority (lower number): mentioned by key stakeholder
- +1 priority: references a metric you own
- Override to P1: any data quality failure or production data outage

---

## Key Data Sources & Pipelines

<!-- List your primary data sources. Example format: -->

| Source | Tool | Cadence | Owner |
|---|---|---|---|
| `[SOURCE_1]` | [Fivetran / custom / etc.] | [Daily / hourly] | [TEAM/PERSON] |
| `[SOURCE_2]` | [dbt model] | [On run] | [TEAM/PERSON] |
| `[SOURCE_3]` | [Google Sheets / API] | [Manual / scheduled] | [TEAM/PERSON] |

---

## Active Workstreams

<!-- Update this section regularly with current projects. -->

| Workstream | Description | Status | Owner |
|---|---|---|---|
| `[PROJECT_1]` | [Brief description] | [In Progress / Planning / Blocked] | [YOUR_NAME] |
| `[PROJECT_2]` | [Brief description] | [In Progress / Planning / Blocked] | [YOUR_NAME] |

---

## Key Metrics

<!-- List the metrics the analytics-engineer owns. -->

| Metric | Definition | Primary Model |
|---|---|---|
| `[METRIC_1]` | [Formula or definition] | `[dbt_model_name]` |
| `[METRIC_2]` | [Formula or definition] | `[dbt_model_name]` |
