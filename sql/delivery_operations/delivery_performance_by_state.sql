SELECT
    c.customer_state,

    COUNT(*) AS total_orders,

    SUM(o.delivered_flag) AS delivered_orders,

    SUM(o.late_delivery_flag) AS late_deliveries,

    ROUND(
        100.0 * SUM(o.late_delivery_flag) /
        NULLIF(COUNT(o.late_delivery_flag), 0),
        2
    ) AS late_delivery_rate,

    ROUND(
        AVG(
            CASE
                WHEN o.delivery_days >= 0
                THEN o.delivery_days
            END
        ),
        2
    ) AS avg_delivery_days

FROM workspace.ecommerce.gold_fact_orders o

LEFT JOIN workspace.ecommerce.gold_dim_customers c
    ON o.customer_id = c.customer_id

WHERE o.order_purchase_timestamp >= '2017-01-01'
  AND o.order_purchase_timestamp < '2018-09-01'

GROUP BY c.customer_state

ORDER BY late_delivery_rate DESC;
