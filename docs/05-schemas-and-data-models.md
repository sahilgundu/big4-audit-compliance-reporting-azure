# 05 – Schemas & Data Models

This document summarises the main entities and tables.

## 5.1 Contracts

- **transactions.schema.json**
  - Defines the envelope for healthcare-style transactions used in both streaming and batch pipelines.
- **risk_scores.schema.json**
  - Defines the shape of ML scoring outputs.

See `contracts/` for full JSON Schema definitions.

## 5.2 Core analytical tables (Snowflake)

- `analytics.fact_transactions_compliance`
  - Grain: one row per transaction.
  - Key fields: transaction_id, patient_id, facility_id, event_date.
  - Compliance flags: late_submission_flag, missing_consent_flag, invalid_code_flag, etc.

- `analytics.risk_scores`
  - Grain: one row per transaction + model_version.
  - Key fields: risk_score_id, transaction_id, model_version.
  - Measures: score, score_band.
  - Metadata: model_name, features_version, scored_at, pipeline_run_id.

- `analytics.dim_patient_surrogate`
  - Surrogate view of patient information, with PHI removed or heavily masked.

- `analytics.dim_facility`
  - Facility attributes such as region, type, risk_tier.

## 5.3 Partitioning & clustering

- Snowflake **micro-partitioning** used for:
  - `event_date` (natural partition key).
  - Cluster keys: `(facility_id, line_of_business)` for fact tables.
- Synapse tables follow similar patterns for distributed keys and clustered columnstore indexes.

These choices are tuned for:
- Date-bounded queries (by filing period).
- Facility / line-of-business filters common in compliance analysis.
