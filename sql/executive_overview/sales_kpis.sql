-- Sales KPIs
-- Analysis Period: Jan 2017 - Aug 2018

SELECT
    ROUND(SUM(item_sales_value), 2)
        AS total_product_sales,
    ROUND(SUM(item_freight_value), 2)
        AS total_freight,
    COUNT(DISTINCT order_id)
        AS orders_with_items,
    ROUND(
        SUM(item_sales_value) /
        COUNT(DISTINCT order_id), 2
    ) AS avg_product_sales_per_order
FROM workspace.ecommerce.gold_fact_order_items WHERE order_id IN ( SELECT order_id FROM workspace.ecommerce.gold_fact_orders WHERE order_purchase_timestamp >= '2017-01-01' AND order_purchase_timestamp < '2018-09-01' )
