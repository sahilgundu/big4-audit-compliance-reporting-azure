# 09 – Orchestration & Operations

## 9.1 Orchestration

- ADF orchestrates:
  - Ingestion from source systems.
  - Loading of raw and curated layers in Synapse.
  - Loads into Snowflake.

- Synapse handles:
  - Long-running transforms.
  - Streaming jobs.

## 9.2 Operational patterns

- **Idempotent loads** – batch jobs keyed by `(source, event_date)` to allow safe replay.
- **Parameterised pipelines** – date and client identifiers passed as parameters.
- **Run metadata** – each run stamped with `pipeline_run_id` and stored in audit tables.

See `RUNBOOK.md` for concrete replay and backfill steps.
