1.
SELECT 
  od.category,
  SUM(od.amount) AS total_sales,
  st.target AS sales_target
FROM order_details od
JOIN order_list ol
  ON od.order_id = ol.order_id
JOIN sales_target st
  ON od.category = st.category
WHERE ol.order_date >= DATE '2018-04-01'
  AND ol.order_date <  DATE '2018-05-01'
  AND st.month_of_order_date = 'Apr-18'
GROUP BY od.category, st.target
ORDER BY total_sales DESC;

2.
SELECT 
  state,
  COUNT(DISTINCT order_id) AS total_orders
FROM order_list
GROUP BY state
HAVING COUNT(DISTINCT order_id) > 1
ORDER BY COUNT(DISTINCT order_id) DESC;

3.
SELECT
category,
sub_category,
SUM(amount) AS total_revenue,
SUM(profit) AS total_profit,
CASE
WHEN SUM(profit) / NULLIF(SUM(amount), 0) < 0.05 THEN 'Low Profit Margin'
ELSE 'High Profit Margin'
END AS profit_margin_category
FROM order_details
GROUP BY category, sub_category
HAVING SUM(amount) > 10000
AND SUM(profit) / NULLIF(SUM(amount), 0) < 0.05
ORDER BY total_revenue DESC;

4.
SELECT 
category,
sub_category,
SUM(profit) AS Total_profit,
SUM(quantity) AS Total_quantity,
SUM(profit)/SUM(quantity) AS Profit_per_unit
FROM order_details
GROUP BY category,sub_category
ORDER BY Profit_per_unit DESC;

5.
SELECT 
customername,
COUNT(DISTINCT category) AS Unique_category
FROM order_list ol
JOIN order_details od
ON ol.order_id = od.order_id
GROUP BY customername
HAVING COUNT(DISTINCT category) > 1;

6.
WITH product_revenue AS (
  SELECT
    category,
    sub_category,
    SUM(amount) AS total_revenue
  FROM order_details
  GROUP BY category, sub_category
),
category_avg AS (
  SELECT
    category,
    AVG(total_revenue) AS avg_revenue
  FROM product_revenue
  GROUP BY category
)
SELECT
  p.category,
  p.sub_category,
  p.total_revenue
FROM product_revenue p
JOIN category_avg c
  ON p.category = c.category
WHERE p.total_revenue > c.avg_revenue
ORDER BY p.category, p.total_revenue DESC;
