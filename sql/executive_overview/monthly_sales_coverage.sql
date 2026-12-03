
-- Monthly Sales Coverage
-- Analysis Period: January 2017 - August 2018

SELECT
    DATE_TRUNC('MONTH', order_purchase_timestamp)
        AS purchase_month,

    COUNT(*) AS total_orders,

    MIN(CAST(order_purchase_timestamp AS DATE))
        AS first_purchase_date,

    MAX(CAST(order_purchase_timestamp AS DATE))
        AS last_purchase_date

FROM workspace.ecommerce.gold_fact_orders

WHERE order_purchase_timestamp >= '2017-01-01'
  AND order_purchase_timestamp < '2018-09-01'

GROUP BY
    DATE_TRUNC('MONTH', order_purchase_timestamp)

ORDER BY purchase_month;
