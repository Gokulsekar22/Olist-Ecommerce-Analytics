
-- Customer Order Frequency Analysis
-- Analysis Period: January 2017 - August 2018

WITH customer_orders AS (
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS order_count

    FROM workspace.ecommerce.gold_fact_orders o

    INNER JOIN workspace.ecommerce.gold_dim_customers c
        ON o.customer_id = c.customer_id

    WHERE o.order_purchase_timestamp >= '2017-01-01'
      AND o.order_purchase_timestamp < '2018-09-01'

    GROUP BY c.customer_unique_id
)

SELECT
    CASE
        WHEN order_count = 1 THEN '1 Order'
        WHEN order_count = 2 THEN '2 Orders'
        WHEN order_count = 3 THEN '3 Orders'
        ELSE '4+ Orders'
    END AS order_frequency,

    CASE
        WHEN order_count = 1 THEN 1
        WHEN order_count = 2 THEN 2
        WHEN order_count = 3 THEN 3
        ELSE 4
    END AS frequency_sort,

    COUNT(*) AS customer_count

FROM customer_orders

GROUP BY 1, 2

ORDER BY frequency_sort;
