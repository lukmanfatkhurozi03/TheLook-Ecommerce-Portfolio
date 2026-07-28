-- top 10 product
SELECT
    p.id AS product_id,
    p.name AS product_name,
    p.category,
    ROUND(SUM(oi.sale_price), 2) AS total_revenue
FROM `bigquery-public-data.thelook_ecommerce.order_items` AS oi
JOIN `bigquery-public-data.thelook_ecommerce.products` AS p
    ON oi.product_id = p.id
WHERE oi.status = 'Complete'
GROUP BY
    p.id,
    p.name,
    p.category
ORDER BY total_revenue DESC
LIMIT 10;