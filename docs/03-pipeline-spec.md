# 03 – Pipeline Specification

This document specifies the main data pipelines and their interfaces.

## 3.1 Streaming Pipeline (ETL) – Risk scoring

- **Input:** JSON messages conforming to `contracts/transactions.schema.json`.
- **Ingress:** Azure Event Hubs (partitioned by facility / region).
- **Processing:**
  - Synapse Spark Streaming job with:
    - Schema validation
    - Null/range checks
    - Enrichment with reference datasets
  - Feature engineering for the risk model.
  - Call to Azure ML or in-cluster model for scoring.
- **Output:**
  - Intermediate features in Synapse curated tables.
  - Final scores in Snowflake `analytics.risk_scores`.

## 3.2 Batch Pipeline (ELT) – Compliance marts

- **Input:** Daily/Hourly extracts from EHR, billing, and reference systems.
- **Ingress:** ADF copy activities write to ADLS raw.
- **Transformations in Synapse:**
  - Load raw files into `raw.*` tables.
  - Conform and join into `curated.*`.
  - Compute compliance metrics and flags into `conformance.*`.
- **Load to Snowflake:**
  - `COPY INTO` commands into `analytics.fact_transactions_compliance`, `dim_patient_surrogate`, etc.
- **Schedule:**
  - Main batch: 01:00–05:30 UTC daily.
  - Optional intraday runs for high-priority clients.

## 3.3 Supporting jobs

- **Reference data refresh:** loads provider, facility, and code master data.
- **DQ checks:** separate pipeline that runs rule bundles and writes results to DQ tables.
- **SLO monitors:** scheduled queries pushing metrics to Log Analytics / dashboards.
