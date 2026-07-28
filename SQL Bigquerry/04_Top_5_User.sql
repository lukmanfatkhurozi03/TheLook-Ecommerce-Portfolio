SELECT
    u.id AS customer_id,
    CONCAT(u.first_name, ' ', u.last_name) AS customer_name,
    ROUND(SUM(oi.sale_price), 2) AS total_revenue
FROM `bigquery-public-data.thelook_ecommerce.users` AS u
INNER JOIN `bigquery-public-data.thelook_ecommerce.orders` AS o
    ON u.id = o.user_id
INNER JOIN `bigquery-public-data.thelook_ecommerce.order_items` AS oi
    ON o.order_id = oi.order_id
WHERE oi.status = 'Complete'
GROUP BY
    u.id,
    CONCAT(u.first_name, ' ', u.last_name)
ORDER BY total_revenue DESC
LIMIT 5;