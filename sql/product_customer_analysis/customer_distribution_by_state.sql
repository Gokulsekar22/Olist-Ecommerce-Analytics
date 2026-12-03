-- Customer Distribution by State
-- Analysis Period: January 2017 - August 2018
SELECT
    customer_state,

    COUNT(DISTINCT customer_unique_id)
        AS unique_customers,

    COUNT(DISTINCT customer_id)
        AS customer_records

FROM workspace.ecommerce.gold_dim_customers c

WHERE customer_state IS NOT NULL
  AND c.customer_unique_id IN (
      SELECT o_c.customer_unique_id
      FROM workspace.ecommerce.gold_fact_orders o
      INNER JOIN workspace.ecommerce.gold_dim_customers o_c
          ON o.customer_id = o_c.customer_id
      WHERE o.order_purchase_timestamp >= '2017-01-01'
        AND o.order_purchase_timestamp < '2018-09-01'
  )

GROUP BY customer_state

ORDER BY unique_customers DESC;
