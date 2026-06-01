SELECT 
    p.product_name,
    SUM(oi.quantity) AS total_quantity_sold,
    AVG(oi.unit_price) AS unit_price,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.status = 'completed'
GROUP BY p.product_name
ORDER BY total_revenue DESC;