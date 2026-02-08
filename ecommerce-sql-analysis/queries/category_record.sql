SELECT
    p.category,
    COUNT(DISTINCT oi.product_id) AS total_products,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity) AS total_units_sold,
    SUM(p.price * oi.quantity) AS total_revenue,
    ROUND(
        SUM(p.price * oi.quantity) / COUNT(DISTINCT o.order_id),
        2
    ) AS avg_revenue_per_order
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
JOIN orders o
    ON oi.order_id = o.order_id
GROUP BY p.category
ORDER BY total_revenue DESC;