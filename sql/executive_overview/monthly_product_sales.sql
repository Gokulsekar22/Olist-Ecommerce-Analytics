-- Monthly Product Sales Analysis
-- Analysis Period: January 2017 - August 2018

SELECT
    DATE_TRUNC('MONTH', o.order_purchase_timestamp) AS sales_month,
    ROUND(SUM(i.item_sales_value), 2)               AS product_sales,
    ROUND(SUM(i.item_freight_value), 2)             AS freight_value,
    COUNT(DISTINCT i.order_id)                       AS total_orders,
    ROUND(SUM(i.item_sales_value) / NULLIF(COUNT(DISTINCT i.order_id), 0), 2) AS avg_order_value
FROM workspace.ecommerce.gold_fact_order_items i
JOIN workspace.ecommerce.gold_fact_orders o
  ON i.order_id = o.order_id
WHERE o.order_purchase_timestamp >= '2017-01-01'
  AND o.order_purchase_timestamp < '2018-09-01'
GROUP BY 1
