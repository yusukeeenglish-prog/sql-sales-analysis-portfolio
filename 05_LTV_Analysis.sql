-- 05_LTV_Analysis.sql
SELECT
  customer_id,
  SUM(amount) AS ltv
FROM
 `de-training-project-487508.sales_dataset.sales_data`
 GROUP BY
  customer_id
ORDER BY 
 ltv DESC;