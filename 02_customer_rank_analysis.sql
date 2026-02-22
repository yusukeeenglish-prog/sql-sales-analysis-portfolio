-- 02_customer_summary
WITH customer_summary AS (
  SELECT
    customer_id,
    SUM(amount) AS total_amount,
    count(*) AS order_count,
    AVG(amount) AS avg_order_amount,
    CASE
      WHEN SUM(amount) >= 150000 THEN 'VIP'
      WHEN SUM(amount) >= 5000 THEN 'Gold'
      ELSE 'Normal'
    END AS customer_rank
  FROM sales_dataset.sales_data
  GROUP BY customer_id
)
SELECT
  customer_rank,
  COUNT(*) AS customer_count,
  SUM(total_amount) AS total_sales,
  AVG(total_amount) AS avg_ltv,
  AVG(order_count) AS avg_orders
FROM customer_summary
GROUP BY customer_rank
ORDER BY total_sales DESC;
