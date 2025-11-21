# 01 – Context

This document provides business and technical context for the **Compliance Reporting – Big-4 Audit & Consulting Firm (Azure)** case study.

## 1.1 Business context

A Big-4 Audit & Consulting Firm supports multiple healthcare providers that must:

- Meet **HIPAA-style** regulatory requirements.
- Provide **timely, accurate, and auditable** compliance reports.
- Identify **high-risk activity** early to trigger reviews and controls.

Legacy solutions rely on manual extracts and spreadsheets.  
The goal of this platform is to move to **automated, governed data pipelines** with **ML-driven risk scoring**, while preserving strong compliance posture.

## 1.2 Scope

This project focuses on:

- Batch Pipeline (ELT) for compliance marts in Snowflake.
- Streaming Pipeline (ETL) for near-real-time risk signals.
- ML risk scoring pipeline using Azure ML / Synapse Spark.
- Governance, security, lineage, and SLOs around these pipelines.

It does **not** ship any production code; it documents patterns suitable for BFSI / Audit/Compliance projects.
