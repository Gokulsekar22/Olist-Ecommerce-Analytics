SELECT
    CASE p.product_category_name_english
        WHEN 'health_beauty' THEN 'Health & Beauty'
        WHEN 'bed_bath_table' THEN 'Bed, Bath & Table'
        WHEN 'computers_accessories' THEN 'Computers & Accessories'
        WHEN 'watches_gifts' THEN 'Watches & Gifts'
        WHEN 'sports_leisure' THEN 'Sports & Leisure'
        WHEN 'furniture_decor' THEN 'Furniture & Decor'
        WHEN 'garden_tools' THEN 'Garden Tools'
        WHEN 'cool_stuff' THEN 'Cool Stuff'
        WHEN 'housewares' THEN 'Housewares'
        WHEN 'auto' THEN 'Automotive'
        ELSE COALESCE(INITCAP(REPLACE(p.product_category_name_english, '_', ' ')), 'Unknown')
    END AS product_category,

    COUNT(*) AS items_sold,

    COUNT(DISTINCT i.order_id) AS total_orders,

    ROUND(
        SUM(i.item_sales_value), 2
    ) AS product_sales

FROM workspace.ecommerce.gold_fact_order_items i

INNER JOIN workspace.ecommerce.gold_dim_products p
    ON i.product_id = p.product_id

INNER JOIN workspace.ecommerce.gold_fact_orders o
    ON i.order_id = o.order_id

WHERE o.order_purchase_timestamp >= '2017-01-01'
  AND o.order_purchase_timestamp < '2018-09-01'

GROUP BY
    CASE p.product_category_name_english
        WHEN 'health_beauty' THEN 'Health & Beauty'
        WHEN 'bed_bath_table' THEN 'Bed, Bath & Table'
        WHEN 'computers_accessories' THEN 'Computers & Accessories'
        WHEN 'watches_gifts' THEN 'Watches & Gifts'
        WHEN 'sports_leisure' THEN 'Sports & Leisure'
        WHEN 'furniture_decor' THEN 'Furniture & Decor'
        WHEN 'garden_tools' THEN 'Garden Tools'
        WHEN 'cool_stuff' THEN 'Cool Stuff'
        WHEN 'housewares' THEN 'Housewares'
        WHEN 'auto' THEN 'Automotive'
        ELSE COALESCE(INITCAP(REPLACE(p.product_category_name_english, '_', ' ')), 'Unknown')
    END

ORDER BY product_sales DESC

LIMIT 10;
