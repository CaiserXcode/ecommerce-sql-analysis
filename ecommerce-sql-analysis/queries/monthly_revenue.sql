SELECT 
    DATE_FORMAT(o.date, '%Y-%m') AS month,
    concat('Rs. ', SUM(p.price * oi.quantity)) AS revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY month
ORDER BY month;
