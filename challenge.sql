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

-- TASK 3 — Employees Earning Above Their Department Average
SELECT
    e.first_name,
    e.last_name,
    d.name AS department_name,
    e.salary AS employee_salary,
    (
        SELECT AVG(e2.salary)
        FROM employees e2
        WHERE e2.department_id = e.department_id
    ) AS department_avg
FROM employees e, departments d
WHERE e.department_id = d.id
  AND e.salary >
    (
        SELECT AVG(e2.salary)
        FROM employees e2
        WHERE e2.department_id = e.department_id
    )
ORDER BY d.name ASC, e.salary DESC;

-- TASK 4 — Cities with the Most Loyal (Gold) Customers
SELECT
    c.city,
    COUNT(*) AS gold_customer_count
FROM customers c
WHERE c.loyalty_level = 'Gold'
GROUP BY c.city
ORDER BY gold_customer_count DESC, c.city ASC;