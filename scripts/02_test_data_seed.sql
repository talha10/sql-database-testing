-- 02_test_data_seed.sql
-- Seed the mock databases with reliable testing data

-- Insert Customers
INSERT INTO customers (first_name, last_name, email) VALUES
('John', 'Doe', 'john.doe@example.com'),
('Jane', 'Smith', 'jane.smith@example.com'),
('Alice', 'Johnson', 'alice.j@example.com'),
('Bob', 'Wilson', 'b.wilson@qa-test.net');

-- Insert Products
INSERT INTO products (name, price, stock_quantity) VALUES
('Wireless Mouse', 25.99, 150),
('Mechanical Keyboard', 120.00, 45),
('Ultra HD Monitor', 350.50, 20),
('USB-C Cable', 12.99, 300),
('Webcam 1080p', 55.00, 0); -- Deliberately out of stock

-- Insert Orders
-- Order 1: John Doe, 2 Items
INSERT INTO orders (customer_id, total_amount, status, order_date) VALUES 
(1, 145.99, 'DELIVERED', '2023-10-01 10:00:00');

-- Order 2: Jane Smith, 1 Item
INSERT INTO orders (customer_id, total_amount, status, order_date) VALUES 
(2, 350.50, 'PROCESSING', '2023-10-15 14:30:00');

-- Order 3: John Doe, Multiple Cables
INSERT INTO orders (customer_id, total_amount, status, order_date) VALUES 
(1, 38.97, 'PENDING', '2023-11-20 09:15:00');

-- Insert Order Items
-- Associate Order 1 items
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1, 1, 1, 25.99),
(1, 2, 1, 120.00);

-- Associate Order 2 item
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(2, 3, 1, 350.50);

-- Associate Order 3 items
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(3, 4, 3, 12.99);
