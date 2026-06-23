-- Create Tables
CREATE TABLE product (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    price NUMERIC(10, 2) NOT NULL,
    product_description TEXT
);

CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(id)
);

CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    product_id INT REFERENCES product(id),
    order_id INT REFERENCES orders(id)
);

-- Insert 10 Values into Product Table
INSERT INTO product (name, price, product_description) VALUES
('Wireless Mouse', 25.00, 'Ergonomic 2.4GHz mouse'),
('Mechanical Keyboard', 85.50, 'RGB backlit blue switch keyboard'),
('Gaming Monitor', 299.99, '27 inch 144Hz IPS display'),
('USB-C Hub', 45.00, '7-in-1 multi-port adapter'),
('External SSD 1TB', 110.00, 'High-speed portable storage'),
('Bluetooth Headphones', 95.00, 'Over-ear noise cancelling'),
('HD Webcam', 55.00, '1080p streamcam with microphone'),
('Laptop Stand', 30.00, 'Adjustable aluminum riser'),
('Desk Pad', 15.00, 'Extra large microfiber mat'),
('HDMI Cable 6ft', 12.50, 'High speed 4K support');

-- Insert Sample Customers
INSERT INTO customers (name, email) VALUES
('John Doe', 'john@gmail.com'),
('Jane Smith', 'jane@aoldial.com'),
('Rahul Kumar', 'rahul@outlook.com'),
('Alice Vance', 'alice@gmail.com');

-- Insert Sample Orders
INSERT INTO orders (customer_id) VALUES
(1), (1), -- John placed 2 orders
(2),      -- Jane placed 1 order
(3), (3), (3); -- Rahul placed 3 orders
-- Alice (id: 4) has placed 0 orders

-- Insert Sample Order Items (Linking orders to products)
INSERT INTO order_items (order_id, product_id) VALUES
(1, 1), (1, 2), -- Order 1 has Mouse and Keyboard
(2, 3),         -- Order 2 has Monitor
(3, 1),         -- Order 3 has Mouse
(4, 4),         -- Order 4 has USB-C Hub
(5, 6);         -- Order 5 has Headphones
-- Note: Products like 'External SSD', 'HD Webcam', etc., were never ordered.







SELECT id, name, price, product_description
FROM product
WHERE price > (SELECT AVG(price) FROM product);




SELECT id, name 
FROM customers 
WHERE id IN (SELECT DISTINCT customer_id FROM orders);



SELECT id, name 
FROM customers 
WHERE id NOT IN (SELECT DISTINCT customer_id FROM orders WHERE customer_id IS NOT NULL);




SELECT id, customer_id 
FROM orders 
WHERE customer_id = (SELECT id FROM customers WHERE email = 'john@gmail.com');



SELECT id, name 
FROM product 
WHERE id NOT IN (SELECT DISTINCT product_id FROM order_items WHERE product_id IS NOT NULL);









SELECT 
    c.id, 
    c.name,
    -- Subquery in SELECT to count orders per customer without a JOIN or GROUP BY
    (SELECT COUNT(*) FROM orders o WHERE o.customer_id = c.id) AS order_count
FROM customers c
WHERE 
    -- Filter: Compare current customer's count against the average of all customer counts
    (SELECT COUNT(*) FROM orders o WHERE o.customer_id = c.id) > 
    (
        SELECT AVG(cust_orders.cnt) 
        FROM (
            SELECT (SELECT COUNT(*) FROM orders o WHERE o.customer_id = cust.id) AS cnt 
            FROM customers cust
        ) cust_orders
    );