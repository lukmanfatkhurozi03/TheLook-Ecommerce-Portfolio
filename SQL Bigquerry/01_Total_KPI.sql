SELECT
    (
        SELECT ROUND(SUM(sale_price), 2)
        FROM `bigquery-public-data.thelook_ecommerce.order_items`
        WHERE status = 'Complete'
    ) AS total_revenue,

    (
        SELECT COUNT(DISTINCT user_id)
        FROM `bigquery-public-data.thelook_ecommerce.orders`
        WHERE status = 'Complete'
    ) AS total_customers,

    (
        SELECT COUNT(DISTINCT order_id)
        FROM `bigquery-public-data.thelook_ecommerce.orders`
        WHERE status = 'Complete'
    ) AS total_orders,

    (
        SELECT COUNT(id)
        FROM `bigquery-public-data.thelook_ecommerce.order_items`
        WHERE status = 'Complete'
    ) AS total_products_sold;