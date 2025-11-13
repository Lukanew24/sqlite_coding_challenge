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

-- TASK 2 — Total Revenue by Product Category
SELECT
    p.category,
    SUM(oi.quantity * oi.unit_price) AS revenue
FROM products p, order_items oi, orders o
WHERE oi.product_id = p.id
  AND oi.order_id   = o.id
GROUP BY p.category
ORDER BY revenue DESC;