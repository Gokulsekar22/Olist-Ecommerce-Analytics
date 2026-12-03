SELECT
  ROUND(SUM(p.payment_value), 2) AS total_payment_value,
  SUM(p.valid_payment_flag) AS total_valid_payments,
  SUM(p.zero_payment_flag) AS zero_payments,
  SUM(p.invalid_installment_flag) AS invalid_installments,
  SUM(p.undefined_payment_flag) AS undefined_payment_types,
  ROUND(
    100.0 * (
      SELECT COUNT(*)
      FROM workspace.ecommerce.gold_fact_orders o2
      LEFT JOIN (
        SELECT order_id, SUM(payment_amount) AS pay_total
        FROM workspace.ecommerce.gold_fact_payments
        GROUP BY order_id
      ) pay ON o2.order_id = pay.order_id
      LEFT JOIN (
        SELECT order_id, SUM(total_item_value) AS item_total
        FROM workspace.ecommerce.gold_fact_order_items
        GROUP BY order_id
      ) itm ON o2.order_id = itm.order_id
      WHERE o2.order_purchase_timestamp >= '2017-01-01'
        AND o2.order_purchase_timestamp < '2018-09-01'
        AND pay.pay_total IS NOT NULL
        AND itm.item_total IS NOT NULL
        AND ABS(pay.pay_total - itm.item_total) <= 0.01
    ) / NULLIF(COUNT(DISTINCT o.order_id), 0),
    2
  ) AS order_payment_reconciliation_rate
FROM workspace.ecommerce.gold_fact_orders o LEFT JOIN workspace.ecommerce.gold_fact_payments p
  ON o.order_id = p.order_id
WHERE o.order_purchase_timestamp >= '2017-01-01'
  AND o.order_purchase_timestamp < '2018-09-01'
