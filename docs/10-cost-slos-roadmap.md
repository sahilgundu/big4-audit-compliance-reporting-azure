# 10 – Cost, SLOs & Roadmap

## 10.1 Cost controls

- Use appropriately sized Synapse and Snowflake compute; suspend when idle.
- Partition and cluster fact tables for efficient pruning.
- Use tiered storage in ADLS for historical data.

## 10.2 SLO summary

- Streaming latency p95 < 90 seconds.
- Batch completion by T+1 06:00 UTC.
- DQ pass rate ≥ 97% on critical rules.

## 10.3 Roadmap (examples)

- Add more granular ML models per specialty or product line.
- Extend lineage coverage to downstream regulatory filings.
- Integrate automated privacy checks and PHI scanning tools.
