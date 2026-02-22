-- 01_customer_summary
SELECT
  customer_id,
  SUM(amount) AS total_amount,
  COUNT(*) AS order_count,
  AVG(amount) AS avg_order_amount,
  CASE
    WHEN SUM(amount) >= 30000 THEN 'VIP'
    WHEN SUM(amount) >= 15000 THEN 'Gold'
    ELSE 'Normal'
  END AS customer_rank
FROM sales_dataset.sales_data
GROUP BY customer_id;