# 02 – Architecture Overview

This document expands the high-level architecture of the platform.

## 2.1 Components

- **Azure Data Factory (ADF)** – Batch orchestration and ingestion from EHR, billing, and reference systems.
- **Azure Data Lake Storage Gen2 (ADLS)** – Raw landing zone for batch files.
- **Azure Synapse** – SQL pools and Spark pools for transformations.
- **Azure Event Hubs** – Streaming ingestion for near-real-time events.
- **Azure ML** – Model registry and scoring endpoints.
- **Snowflake** – Analytics and serving layer for compliance marts and risk scores.
- **Power BI** – Reporting and dashboarding for auditors and operations.
- **Microsoft Purview** – Data catalog and lineage.
- **Azure Monitor / Log Analytics** – Observability and SLO tracking.
- **Key Vault** – Secrets and key management.

## 2.2 Pipelines

### Streaming Pipeline (ETL)

- Sources push JSON events to **Event Hubs**.
- **Synapse Spark Streaming** reads from Event Hubs, validates against `transactions.schema.json`, and writes to **Synapse curated tables**.
- Synapse jobs call **Azure ML** or embedded models to compute risk scores.
- Results are landed in **Snowflake `risk_scores`** for downstream use.

### Batch Pipeline (ELT)

- ADF loads nightly extracts into **ADLS** (raw).
- Raw files are loaded into **Synapse raw** tables.
- Transformations in Synapse produce **curated** and **conformance** layers.
- Snowflake loads curated data into **compliance marts** and dimensional models.
- Power BI connects to Snowflake for interactive analytics.

## 2.3 Zones & layers

- **Raw** – closely mirrors source schemas, minimal transformation.
- **Staging** – normalized codes, standardized datatypes, masked IDs.
- **Curated** – business-friendly tables aligned with compliance concepts.
- **Marts** – reporting-ready structures (star/snowflake schema) in Snowflake.

Each layer is documented in `docs/05-schemas-and-data-models.md`.
