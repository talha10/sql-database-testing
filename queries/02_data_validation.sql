-- 02_data_validation.sql
-- Backend Business Logic validation checks

-- 1. INCONSISTENCY CHECK: Check if any Order's cached total_amount differs from the sum of its items
-- Business Rule: The static total_amount in the orders table MUST equal the dynamic sum of order_items.
-- Output should be EMPTY if data is valid.
SELECT 
    o.order_id,
    o.total_amount AS cached_total,
    SUM(oi.quantity * oi.unit_price) AS calculated_total
FROM 
    orders o
JOIN 
    order_items oi ON o.order_id = oi.order_id
GROUP BY 
    o.order_id, o.total_amount
HAVING 
    o.total_amount != SUM(oi.quantity * oi.unit_price);


-- 2. CONSTRAINT VALIDATION: Test intentional failure of CHECK constraint
-- We will attempt to insert a negative price, which should be rejected by the DB.
-- Uncommenting the transaction below will result in:
-- "ERROR: new row for relation 'products' violates check constraint 'products_price_check'"

/*
BEGIN;
INSERT INTO products (name, price, stock_quantity) VALUES ('Faulty Item', -10.00, 5);
COMMIT;
*/


-- 3. VALIDATE CASCADING DELETES
-- Deleting a customer should automatically delete their orders and order_items.
-- Transaction rolled back to preserve test data, but structure validates logic.
BEGIN;
    -- Delete John Doe (Customer 1)
    DELETE FROM customers WHERE customer_id = 1;

    -- If DELETE CASCADE is correct, these should return 0 rows
    SELECT count(*) AS remaining_orders FROM orders WHERE customer_id = 1;
    SELECT count(*) AS remaining_items FROM order_items 
    WHERE order_id IN (SELECT order_id FROM orders WHERE customer_id = 1);
ROLLBACK;
