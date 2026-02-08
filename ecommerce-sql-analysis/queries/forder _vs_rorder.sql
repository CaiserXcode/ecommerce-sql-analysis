SELECT 
    o.customer_id,
    o.order_id,
    CASE 
        WHEN ROW_NUMBER() OVER (PARTITION BY o.customer_id ORDER BY o.date) = 1
        THEN 'First Order'
        ELSE 'Repeat Order'
    END AS order_type
FROM orders o;