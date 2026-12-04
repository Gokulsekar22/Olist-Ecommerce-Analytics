SELECT
  COUNT(*) AS total_orders,
  SUM(CASE WHEN pay_total IS NULL THEN 1 ELSE 0 END) AS missing_payments,
  SUM(CASE WHEN pay_total IS NOT NULL AND item_total IS NULL THEN 1 ELSE 0 END) AS missing_items,
  SUM(CASE WHEN pay_total IS NOT NULL AND item_total IS NOT NULL AND ABS(pay_total - item_total) > 0.01 THEN 1 ELSE 0 END) AS amount_mismatch,
  SUM(CASE WHEN pay_total IS NOT NULL AND item_total IS NOT NULL AND ABS(pay_total - item_total) <= 0.01 THEN 1 ELSE 0 END) AS reconciled_orders,
  ROUND(100.0 * SUM(CASE WHEN pay_total IS NOT NULL AND item_total IS NOT NULL AND ABS(pay_total - item_total) <= 0.01 THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0), 2) AS reconciliation_rate_all_orders,
  ROUND(100.0 * SUM(CASE WHEN pay_total IS NOT NULL AND item_total IS NOT NULL AND ABS(pay_total - item_total) <= 0.01 THEN 1 ELSE 0 END) / NULLIF(SUM(CASE WHEN pay_total IS NOT NULL AND item_total IS NOT NULL THEN 1 ELSE 0 END), 0), 2) AS reconciliation_rate_matched_subset,
  SUM(in_window) AS window_total_orders,
  SUM(CASE WHEN in_window = 1 AND pay_total IS NULL THEN 1 ELSE 0 END) AS window_missing_payments,
  SUM(CASE WHEN in_window = 1 AND pay_total IS NOT NULL AND item_total IS NULL THEN 1 ELSE 0 END) AS window_missing_items,
  SUM(CASE WHEN in_window = 1 AND pay_total IS NOT NULL AND item_total IS NOT NULL AND ABS(pay_total - item_total) > 0.01 THEN 1 ELSE 0 END) AS window_amount_mismatch,
  SUM(CASE WHEN in_window = 1 AND pay_total IS NOT NULL AND item_total IS NOT NULL AND ABS(pay_total - item_total) <= 0.01 THEN 1 ELSE 0 END) AS window_reconciled_orders,
  ROUND(100.0 * SUM(CASE WHEN in_window = 1 AND pay_total IS NOT NULL AND item_total IS NOT NULL AND ABS(pay_total - item_total) <= 0.01 THEN 1 ELSE 0 END) / NULLIF(SUM(in_window), 0), 2) AS window_reconciliation_rate_all_orders,
  ROUND(100.0 * SUM(CASE WHEN in_window = 1 AND pay_total IS NOT NULL AND item_total IS NOT NULL AND ABS(pay_total - item_total) <= 0.01 THEN 1 ELSE 0 END) / NULLIF(SUM(CASE WHEN in_window = 1 AND pay_total IS NOT NULL AND item_total IS NOT NULL THEN 1 ELSE 0 END), 0), 2) AS window_reconciliation_rate_matched_subset
FROM (
  SELECT
    o.order_id,
    CASE WHEN o.order_purchase_timestamp >= '2017-01-01'
          AND o.order_purchase_timestamp < '2018-09-01'
         THEN 1 ELSE 0 END AS in_window,
    (SELECT SUM(p.payment_amount)
       FROM workspace.ecommerce.gold_fact_payments p
      WHERE p.order_id = o.order_id) AS pay_total,
    (SELECT SUM(i.total_item_value)
       FROM workspace.ecommerce.gold_fact_order_items i
      WHERE i.order_id = o.order_id) AS item_total
  FROM workspace.ecommerce.gold_fact_orders o
) t
