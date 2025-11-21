# ADR-0001 – Use ADF + Synapse + Snowflake + Azure ML for Compliance Reporting

## Context

We need a cloud data platform on Azure that supports:

- Batch Pipeline (ELT) for historical compliance reporting.
- Streaming Pipeline (ETL) for near-real-time risk scoring.
- Strong governance and auditability in BFSI / healthcare-style context.

## Decision

We will:

- Use **Azure Data Factory (ADF)** for batch orchestration and ingestion.
- Use **Azure Synapse** (SQL + Spark) as the primary compute and transformation layer.
- Use **Snowflake** as the serving and analytics layer for compliance marts and risk scores.
- Use **Azure Event Hubs** and **Synapse Spark Streaming** for streaming ingestion.
- Use **Azure ML** to host and version risk scoring models.

## Consequences

- Clear separation of concerns:
  - ADF for orchestration
  - Synapse for heavy transforms
  - Snowflake for serving and BI
  - Azure ML for ML lifecycle
- Slightly higher operational complexity (multiple managed services).
- Strong alignment with typical Big-4 / enterprise Azure stacks.
