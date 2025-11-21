-- Example QC and reconciliation queries for the compliance reporting platform

-- 1) Daily volume check – transactions
SELECT
  event_date,
  COUNT(*) AS tx_count
FROM analytics.fact_transactions_compliance
GROUP BY event_date
ORDER BY event_date DESC
LIMIT 30;

-- 2) Join coverage – every scored transaction should exist in compliance facts
SELECT
  COUNT(*) AS missing_in_facts
FROM analytics.risk_scores rs
LEFT JOIN analytics.fact_transactions_compliance f
  ON rs.transaction_id = f.transaction_id
WHERE f.transaction_id IS NULL;

-- 3) Risk band distribution – simple sanity check
SELECT
  score_band,
  COUNT(*) AS cnt,
  ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2) AS pct
FROM analytics.risk_scores
GROUP BY score_band
ORDER BY score_band;

-- 4) Late submissions – example compliance KPI
SELECT
  event_date,
  COUNT(*) AS late_count
FROM analytics.fact_transactions_compliance
WHERE late_submission_flag = TRUE
GROUP BY event_date
ORDER BY event_date DESC
LIMIT 30;
