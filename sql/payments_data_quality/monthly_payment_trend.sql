SELECT
    DATE_TRUNC('MONTH', o.order_purchase_timestamp) AS payment_month,
    COUNT(*) AS payment_transactions,
    ROUND(SUM(p.payment_value), 2) AS total_payment_value,
    ROUND(AVG(p.payment_value), 2) AS average_payment_value

FROM workspace.ecommerce.gold_fact_orders o

INNER JOIN workspace.ecommerce.gold_fact_payments p
    ON o.order_id = p.order_id

WHERE o.order_purchase_timestamp >= '2017-01-01'
  AND o.order_purchase_timestamp < '2018-09-01'

GROUP BY DATE_TRUNC('MONTH', o.order_purchase_timestamp)

ORDER BY payment_month;
