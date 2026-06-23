CREATE TABLE customer (
    id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    location VARCHAR(100) NOT NULL
);

INSERT INTO customer (id, customer_name, email, location) VALUES
(1, 'Arjun', 'arjun@gmail.com', 'Chennai'),
(2, 'Rahul', 'rahul@gmail.com', 'Mumbai'),
(3, 'Kiran', 'kiran@gmail.com', 'Coimbatore'),
(4, 'Priya', 'priya@gmail.com', 'Hyderabad'),
(5, 'Anjali', 'anjali@gmail.com', 'Cochin'),
(6, 'Vijay', 'vijay@gmail.com', 'Delhi'),
(7, 'Sneha', 'sneha@gmail.com', 'Chandigarh'),
(8, 'Ravi', 'ravi@gmail.com', 'Bangalore'),
(9, 'Deepak', 'deepak@gmail.com', 'Cuddalore'),
(10, 'Meena', 'meena@gmail.com', 'Pune'),
(11, 'Suresh', 'suresh@gmail.com', 'Chengalpattu'),
(12, 'Nisha', 'nisha@gmail.com', 'Kolkata'),
(13, 'Amit', 'amit@gmail.com', 'Calicut'),
(14, 'Pooja', 'pooja@gmail.com', 'Ahmedabad'),
(15, 'Manoj', 'manoj@gmail.com', 'Coonoor'),
(16, 'Kavya', 'kavya@gmail.com', 'Mysore'),
(17, 'Rohan', 'rohan@gmail.com', 'Chikmagalur'),
(18, 'Divya', 'divya@gmail.com', 'Jaipur'),
(19, 'Akash', 'akash@gmail.com', 'Chitradurga'),
(20, 'Neha', 'neha@gmail.com', 'Surat');

SELECT * FROM customer;

-----------------------------------------------------------------

CREATE TABLE product1 (
    id INT PRIMARY KEY,
    product_name VARCHAR(100) UNIQUE,
    product_price DECIMAL(10,2) NOT NULL,
    product_description VARCHAR(255)
);

INSERT INTO product1 (id, product_name, product_price, product_description) VALUES
(1, 'Laptop', 55000.00, 'Dell Laptop'),
(2, 'Mobile', 25000.00, 'Samsung Mobile'),
(3, 'Tablet', 18000.00, 'Android Tablet'),
(4, 'Keyboard', 1200.00, 'Mechanical Keyboard'),
(5, 'Mouse', 800.00, 'Wireless Mouse'),
(6, 'Monitor', 15000.00, 'LED Monitor'),
(7, 'Printer', 9000.00, 'Inkjet Printer'),
(8, 'Speaker', 2500.00, 'Bluetooth Speaker'),
(9, 'Headphones', 3000.00, 'Noise Cancelling Headphones'),
(10, 'Webcam', 1800.00, 'HD Webcam');

select  * from product;

--------------------------------------------------------------------

CREATE TABLE order_details (
    id INT PRIMARY KEY,
    order_name VARCHAR(50) UNIQUE,
    customer_id INT,
    product_id INT,
    unit INT NOT NULL,
    total_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customer(id),
    FOREIGN KEY (product_id) REFERENCES product(id)
);

INSERT INTO order_details
(id, order_name, customer_id, product_id, unit, total_price)
VALUES
(1,'ORD001',1,1,1,55000),
(2,'ORD002',2,2,2,50000),
(3,'ORD003',3,3,1,18000),
(4,'ORD004',4,4,5,6000),
(5,'ORD005',5,5,3,2400),
(6,'ORD006',6,6,2,30000),
(7,'ORD007',7,7,1,9000),
(8,'ORD008',8,8,4,10000),
(9,'ORD009',9,9,2,6000),
(10,'ORD010',10,10,3,5400),

(11,'ORD011',11,1,2,110000),
(12,'ORD012',12,2,1,25000),
(13,'ORD013',13,3,2,36000),
(14,'ORD014',14,4,3,3600),
(15,'ORD015',15,5,5,4000),
(16,'ORD016',16,6,1,15000),
(17,'ORD017',17,7,2,18000),
(18,'ORD018',18,8,3,7500),
(19,'ORD019',19,9,1,3000),
(20,'ORD020',20,10,2,3600),

(21,'ORD021',1,2,4,100000),
(22,'ORD022',2,3,3,54000),
(23,'ORD023',3,4,2,2400),
(24,'ORD024',4,5,6,4800),
(25,'ORD025',5,6,2,30000),
(26,'ORD026',6,7,3,27000),
(27,'ORD027',7,8,2,5000),
(28,'ORD028',8,9,4,12000),
(29,'ORD029',9,10,5,9000),
(30,'ORD030',10,1,1,55000),

(31,'ORD031',11,2,2,50000),
(32,'ORD032',12,3,1,18000),
(33,'ORD033',13,4,4,4800),
(34,'ORD034',14,5,2,1600),
(35,'ORD035',15,6,3,45000),
(36,'ORD036',16,7,1,9000),
(37,'ORD037',17,8,5,12500),
(38,'ORD038',18,9,2,6000),
(39,'ORD039',19,10,4,7200),
(40,'ORD040',20,1,2,110000),

(41,'ORD041',1,3,2,36000),
(42,'ORD042',2,4,3,3600),
(43,'ORD043',3,5,4,3200),
(44,'ORD044',4,6,1,15000),
(45,'ORD045',5,7,2,18000),
(46,'ORD046',6,8,6,15000),
(47,'ORD047',7,9,3,9000),
(48,'ORD048',8,10,2,3600),
(49,'ORD049',9,1,1,55000),
(50,'ORD050',10,2,3,75000);

SELECT * FROM order_details;


SELECT
    o.id,
    o.order_name,
    c.customer_name,
    p.product_name,
    o.unit,
    o.total_price
FROM order_details o
JOIN customer c
    ON o.customer_id = c.id
JOIN product1 p
    ON o.product_id = p.id;


CREATE VIEW customer_product_order_details AS
SELECT
    o.id,
    o.order_name,
    c.customer_name,
    p.product_name,
    o.unit,
    o.total_price
FROM order_details o
JOIN customer c
    ON o.customer_id = c.id
JOIN product1 p
    ON o.product_id = p.id;


SELECT * FROM customer_product_order_details;

-- 1)location-wise order count

SELECT
    c.location,
    COUNT(o.id) AS order_count
FROM customer c
JOIN order_details o
    ON c.id = o.customer_id
GROUP BY c.location
ORDER BY order_count DESC;


-- SELECT
--     c.location,
--     COUNT(o.id) AS order_count
-- FROM customer c
-- JOIN order_details o
--     ON c.id = o.customer_id
-- GROUP BY c.location
-- ORDER BY order_count DESC
-- LIMIT 1;

-- 2)location with the highest number of orders

SELECT
    c.location,
    COUNT(o.id) AS order_count
FROM customer c
JOIN order_details o
    ON c.id = o.customer_id
GROUP BY c.location
HAVING COUNT(o.id) = (
    SELECT MAX(order_count)
    FROM (
        SELECT COUNT(o.id) AS order_count
        FROM customer c
        JOIN order_details o
            ON c.id = o.customer_id
        GROUP BY c.location
    ) x
);

-- 3)locations that have the lowest number of orders

SELECT
    c.location,
    COUNT(o.id) AS order_count
FROM customer c
JOIN order_details o
    ON c.id = o.customer_id
GROUP BY c.location
HAVING COUNT(o.id) = (
    SELECT MIN(order_count)
    FROM (
        SELECT COUNT(o.id) AS order_count
        FROM customer c
        JOIN order_details o
            ON c.id = o.customer_id
        GROUP BY c.location
    ) x
);

-- 4)location vice average value

SELECT
    c.location,
    AVG(o.total_price) AS average_order_value
FROM customer c
JOIN order_details o
    ON c.id = o.customer_id
GROUP BY c.location
ORDER BY average_order_value DESC;

-- 5)-- c_start all of sum amount

SELECT
    c.location,
    SUM(o.total_price) AS total_amount
FROM customer c
JOIN order_details o
    ON c.id = o.customer_id
WHERE c.location LIKE 'C%'
GROUP BY c.location;




select location from customer group by location

select location from customer group by location having location like 'C%';

select distinct (location) from customer