-- Sample Hive queries. Table and column names are assumed.
-- card_txn(txn_id, card_id, txn_date, txn_month, amount, is_fraud, decision)

-- 1. Fraud and wrong blocks by month
SELECT txn_month,
       COUNT(*) AS txns,
       SUM(is_fraud) AS fraud_txns,
       SUM(CASE WHEN is_fraud = 0 AND decision = 'DECLINED' THEN 1 ELSE 0 END) AS wrong_blocks,
       ROUND(100.0 * SUM(is_fraud) / COUNT(*), 4) AS fraud_rate_pct
FROM card_txn
GROUP BY txn_month
ORDER BY txn_month;

-- 2. Month-over-month change in fraud transactions
WITH monthly AS (
  SELECT txn_month, SUM(is_fraud) AS fraud_txns
  FROM card_txn
  GROUP BY txn_month
)
SELECT txn_month,
       fraud_txns,
       fraud_txns - LAG(fraud_txns) OVER (ORDER BY txn_month) AS change_vs_prev_month
FROM monthly;
