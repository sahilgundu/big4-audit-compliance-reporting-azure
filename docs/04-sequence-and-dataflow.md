# 04 – Sequence & Dataflow

This document goes deeper into how data moves through the system.

## 4.1 Streaming sequence

```mermaid
sequenceDiagram
  participant Src as Source App
  participant EH as Event Hubs
  participant SS as Synapse Streaming
  participant AML as Azure ML
  participant SNF as Snowflake

  Src->>EH: Send transaction JSON
  EH-->>SS: Stream events (partitioned)
  SS->>SS: Validate schema & DQ
  SS->>SS: Enrich & engineer features
  SS->>AML: Request risk score
  AML-->>SS: Score + band + model_version
  SS->>SNF: Upsert into analytics.risk_scores
```

## 4.2 Batch sequence

```mermaid
sequenceDiagram
  participant Src as Source System
  participant ADF as ADF Pipeline
  participant ADLS as ADLS Gen2
  participant SYN as Synapse
  participant SNF as Snowflake
  participant PBI as Power BI

  Src->>ADF: Provide extract (SFTP/API)
  ADF->>ADLS: Land raw file
  ADF->>SYN: Trigger load to raw tables
  SYN->>SYN: Transform to curated/compliance facts
  SYN->>SNF: Load compliance marts
  SNF-->>PBI: Power BI refresh
```

## 4.3 ML retraining flow (high level)

- Periodically extract training data from Snowflake / Synapse.
- Train models in Azure ML, log metrics and artifacts.
- Register new model version.
- Deploy scoring pipeline and update active model in configuration.
- Monitor and rollback as described in `RUNBOOK.md`.
