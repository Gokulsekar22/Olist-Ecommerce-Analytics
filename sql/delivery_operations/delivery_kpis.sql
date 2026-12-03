SELECT
    COUNT(*) AS total_orders,

    SUM(delivered_flag) AS delivered_orders,

    SUM(cancelled_flag) AS cancelled_orders,

    SUM(late_delivery_flag) AS late_deliveries,

    ROUND(
        100.0 * SUM(delivered_flag) /
        NULLIF(COUNT(*), 0),
        2
    ) AS delivery_completion_rate,

    ROUND(
        100.0 * SUM(cancelled_flag) /
        NULLIF(COUNT(*), 0),
        2
    ) AS cancellation_rate,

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
        ), 2
    ) AS avg_delivery_days

FROM workspace.ecommerce.gold_fact_orders

WHERE order_purchase_timestamp >= '2017-01-01'
  AND order_purchase_timestamp < '2018-09-01';
