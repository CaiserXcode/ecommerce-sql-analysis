use user_sql; 
SELECT
    category,
    month,
    total_revenue,
    LAG(total_revenue) OVER (
        PARTITION BY category
        ORDER BY month
    ) AS prev_month_revenue,
    ROUND(
        (total_revenue - LAG(total_revenue) OVER (
            PARTITION BY category
            ORDER BY month
        )) * 100.0
        / LAG(total_revenue) OVER (
            PARTITION BY category
            ORDER BY month
        ),
        2
    ) AS mom_growth_percentage
FROM (
    SELECT
        p.category,
        DATE_FORMAT(o.date, '%Y-%m') AS month,
        SUM(p.price * oi.quantity) AS total_revenue
    FROM products p
    JOIN order_items oi
        ON p.product_id = oi.product_id
    JOIN orders o
        ON oi.order_id = o.order_id
    GROUP BY
        p.category,
        DATE_FORMAT(o.date, '%Y-%m')
) monthly_category_revenue
ORDER BY
    category,
    month;