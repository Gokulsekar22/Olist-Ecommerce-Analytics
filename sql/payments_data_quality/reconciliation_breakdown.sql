SELECT
  reconciliation_result,
  COUNT(*) AS order_count
FROM (
  SELECT
    o.order_id,
    CASE
      WHEN pay.pay_total IS NULL THEN 'Missing Payments'
      WHEN itm.item_total IS NULL THEN 'Missing Items'
      WHEN ABS(pay.pay_total - itm.item_total) <= 0.01 THEN 'Reconciled'
      ELSE 'Amount Mismatch'
    END AS reconciliation_result,
    CASE
      WHEN pay.pay_total IS NULL THEN 4
      WHEN itm.item_total IS NULL THEN 3
      WHEN ABS(pay.pay_total - itm.item_total) <= 0.01 THEN 1
      ELSE 2
    END AS result_sort
  FROM workspace.ecommerce.gold_fact_orders o
  LEFT JOIN (
    SELECT order_id, SUM(payment_amount) AS pay_total
    FROM workspace.ecommerce.gold_fact_payments
    GROUP BY order_id
  ) pay ON o.order_id = pay.order_id
  LEFT JOIN (
    SELECT order_id, SUM(total_item_value) AS item_total
    FROM workspace.ecommerce.gold_fact_order_items
    GROUP BY order_id
  ) itm ON o.order_id = itm.order_id
  WHERE o.order_purchase_timestamp >= '2017-01-01'
    AND o.order_purchase_timestamp < '2018-09-01'
) t GROUP BY reconciliation_result ORDER BY MIN(result_sort)
