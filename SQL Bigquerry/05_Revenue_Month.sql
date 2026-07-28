SELECT
    FORMAT_DATE('%Y-%m', DATE(oi.created_at)) AS month,
    ROUND(SUM(oi.sale_price), 2) AS total_revenue
FROM `bigquery-public-data.thelook_ecommerce.order_items` AS oi
WHERE oi.status = 'Complete'
GROUP BY month
ORDER BY month;