--04_monthly_product_sales
SELECT
  DATE_TRUNC(order_date,MONTH) AS year_month,
  product,
  SUM(amount) AS monthly_sales
FROM sales_dataset.sales_data
GROUP BY year_month, product
ORDER BY year_month, monthly_sales DESC;
