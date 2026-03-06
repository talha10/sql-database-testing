-- 01_complex_joins.sql
-- Validation queries testing relationship constraints and Multi-Table Joining logic

-- 1. Get complete Order Receipts (Customer Details + Product Info + Order Totals)
-- Purpose: Verify Many-to-Many mapping works correctly across 4 tables.
SELECT 
    o.order_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    o.order_date,
    p.name AS product_name,
    oi.quantity,
    oi.unit_price,
    (oi.quantity * oi.unit_price) AS line_total,
    o.total_amount AS order_grand_total
FROM 
    orders o
JOIN 
    customers c ON o.customer_id = c.customer_id
JOIN 
    order_items oi ON o.order_id = oi.order_id
JOIN 
    products p ON oi.product_id = p.product_id
ORDER BY 
    o.order_id, product_name;


-- 2. Find Customers without any orders (LEFT JOIN validation)
-- Purpose: QA check to identify inactive users.
SELECT 
    c.customer_id,
    c.email
FROM 
    customers c
LEFT JOIN 
    orders o ON c.customer_id = o.customer_id
WHERE 
    o.order_id IS NULL;


-- 3. Top selling products by revenue
-- Purpose: Aggregate data accurately matching individual order items.
SELECT 
    p.product_id,
    p.name,
    SUM(oi.quantity) as total_units_sold,
    SUM(oi.quantity * oi.unit_price) as total_revenue
FROM 
    products p
JOIN 
    order_items oi ON p.product_id = oi.product_id
GROUP BY 
    p.product_id, p.name
ORDER BY 
    total_revenue DESC;
