--03_daily_sales
SELECT
  order_date,
  SUM(amount) AS daily_sales,
  COUNT(*) AS order_count
FROM sales_dataset.sales_data
GROUP BY order_date
ORDER BY order_date;

