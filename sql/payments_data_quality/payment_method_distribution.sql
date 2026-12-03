SELECT
    payment_type,
    COUNT(*) AS payment_transactions,
    ROUND(SUM(payment_value), 2) AS total_payment_value,
    ROUND(AVG(payment_value), 2) AS average_payment_value
FROM workspace.ecommerce.gold_fact_payments
WHERE order_id IN (
    SELECT order_id
    FROM workspace.ecommerce.gold_fact_orders
    WHERE order_purchase_timestamp >= '2017-01-01'
      AND order_purchase_timestamp < '2018-09-01'
)
GROUP BY payment_type
ORDER BY total_payment_value DESC;
