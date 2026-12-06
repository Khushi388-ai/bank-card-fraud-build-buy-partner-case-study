/* Sample SAS code. Dataset and variable names are assumed. */

/* 1. Fraud vs decision table */
PROC FREQ DATA=card_txn;
  TABLES is_fraud*decision / NOROW NOCOL;
RUN;

/* 2. Fraud and wrong-block rates by month */
PROC SQL;
  SELECT txn_month,
         COUNT(*) AS txns,
         SUM(is_fraud) AS fraud_txns,
         SUM(is_fraud=0 AND decision='DECLINED') AS wrong_blocks,
         100*SUM(is_fraud)/COUNT(*) AS fraud_rate_pct FORMAT=8.4
  FROM card_txn
  GROUP BY txn_month
  ORDER BY txn_month;
QUIT;
