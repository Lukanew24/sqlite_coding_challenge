-- TASK 1 — Top 5 Customers by Total Spend
SELECT
    c.first_name,
    c.last_name,
    SUM(oi.quantity * oi.unit_price) AS total_spend
FROM customers c, orders o, order_items oi
WHERE c.id = o.customer_id
  AND o.id = oi.order_id
GROUP BY c.id, c.first_name, c.last_name
ORDER BY total_spend DESC
LIMIT 5;