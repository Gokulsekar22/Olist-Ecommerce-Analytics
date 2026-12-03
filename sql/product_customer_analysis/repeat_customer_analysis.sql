
-- Repeat Customer Analysis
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
    COUNT(*) AS total_customers,

    SUM(
        CASE WHEN order_count = 1 THEN 1 ELSE 0 END
    ) AS one_time_customers,

    SUM(
        CASE WHEN order_count > 1 THEN 1 ELSE 0 END
    ) AS repeat_customers,

    ROUND(
        100.0 * SUM(
            CASE WHEN order_count > 1 THEN 1 ELSE 0 END
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS repeat_customer_rate,

    ROUND(AVG(order_count), 2)
        AS avg_orders_per_customer

FROM customer_orders;
