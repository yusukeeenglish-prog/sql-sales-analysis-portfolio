--06_purchase_frequency_analysis.sql
SELECT
  customer_id,
  COUNT(*) AS purchase_count,
  MIN(order_date) AS first_purchase,
  MAX(order_date) AS last_purchase,
  DATE_DIFF(MAX(order_date),MIN(order_date), DAY)
    /(COUNT(*) -1) AS avg_purchase_interval_days
  FROM `de-training-project-487508.sales_dataset.sales_data`
  GROUP BY customer_id
  HAVING COUNT(*) >1
  ORDER BY avg_purchase_interval_days;
