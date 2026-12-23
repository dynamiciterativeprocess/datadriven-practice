SELECT
  user_id,
  SUM(total_amount) AS total_revenue
FROM transactions
WHERE transaction_date >= '2026-03-01'
AND transaction_date < '2026-03-30' 
GROUP BY user_id
ORDER BY user_id
