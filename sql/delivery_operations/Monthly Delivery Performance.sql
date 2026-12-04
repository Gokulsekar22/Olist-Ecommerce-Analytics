SELECT
    DATE_TRUNC('MONTH', order_purchase_timestamp)
        AS purchase_month,

    COUNT(*) AS total_orders,

    SUM(delivered_flag) AS delivered_orders,

    SUM(late_delivery_flag) AS late_deliveries,

    COUNT(late_delivery_flag)
        AS orders_with_delivery_timing,

    ROUND(
        100.0 * SUM(late_delivery_flag) /
        NULLIF(COUNT(late_delivery_flag), 0),
        2
    ) AS late_delivery_rate,

    ROUND(
        AVG(
            CASE
                WHEN delivery_days >= 0
                THEN delivery_days
            END
        ),
        2
    ) AS avg_delivery_days

FROM workspace.ecommerce.gold_fact_orders

WHERE order_purchase_timestamp >= '2017-01-01'
  AND order_purchase_timestamp < '2018-09-01'

GROUP BY
    DATE_TRUNC('MONTH', order_purchase_timestamp)

ORDER BY purchase_month;
