-- 03_performance_index_test.sql
-- Query plan tuning and optimizations

-- 1. Analyze Email Lookup Performance
-- Due to 'CREATE INDEX idx_customers_email ON customers(email)', 
-- this should utilize an Index Scan rather than a Sequential Scan.
EXPLAIN ANALYZE
SELECT 
    customer_id, first_name, last_name
FROM 
    customers
WHERE 
    email = 'alice.j@example.com';


-- 2. Analyze Orders by Customer Filter
-- Performance testing the Foreign Key index implementation
EXPLAIN ANALYZE
SELECT 
    order_id, total_amount, status
FROM 
    orders
WHERE 
    customer_id = 2;


-- 3. Cost Analysis of the Complex Join Query
EXPLAIN
SELECT 
    o.order_id, p.name, oi.quantity
FROM 
    orders o
JOIN 
    order_items oi ON o.order_id = oi.order_id
JOIN 
    products p ON oi.product_id = p.product_id
WHERE 
    o.order_date >= '2023-11-01'::timestamp;
