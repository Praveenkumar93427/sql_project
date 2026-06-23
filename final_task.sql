--  Customers Table

-- Stores user details

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    address TEXT,
    created_at DATE
);
--  Categories Table

-- Product categories (Electronics, Fashion, etc.)

CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(100)
);
--  Products Table

-- Stores product details

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    price DECIMAL(10,2),
    stock INT,
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);
--  Orders Table

-- Customer orders

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    status VARCHAR(50),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
--  Order_Items Table

-- Products inside each order

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
--  Payments Table

-- Payment details

CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    order_id INT,
    payment_method VARCHAR(50),
    payment_status VARCHAR(50),
    payment_date DATE,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);
--  Cart Table

-- Temporary shopping cart

CREATE TABLE cart (
    cart_id INT PRIMARY KEY,
    customer_id INT,
    created_at DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
--  Cart_Items Table

-- Items in cart

CREATE TABLE cart_items (
    cart_item_id INT PRIMARY KEY,
    cart_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (cart_id) REFERENCES cart(cart_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
--  Reviews Table

-- Product reviews

CREATE TABLE reviews (
    review_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    rating INT,
    comment TEXT,
    review_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
--  Shipping Table

-- Delivery tracking

CREATE TABLE shipping (
    shipping_id INT PRIMARY KEY,
    order_id INT,
    courier_name VARCHAR(100),
    tracking_number VARCHAR(100),
    delivery_status VARCHAR(50),
    delivery_date DATE,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);








--  Customers (20 values)
INSERT INTO customers VALUES
(1,'Arun Kumar','arun@gmail.com','9876543210','Chennai', '2025-01-01'),
(2,'Bala','bala@gmail.com','9876543211','Madurai', '2025-01-02'),
(3,'Charan','charan@gmail.com','9876543212','Coimbatore', '2025-01-03'),
(4,'Deepa','deepa@gmail.com','9876543213','Salem', '2025-01-04'),
(5,'Eshwar','eshwar@gmail.com','9876543214','Trichy', '2025-01-05'),
(6,'Farhan','farhan@gmail.com','9876543215','Chennai', '2025-01-06'),
(7,'Gokul','gokul@gmail.com','9876543216','Madurai', '2025-01-07'),
(8,'Harish','harish@gmail.com','9876543217','Tirunelveli', '2025-01-08'),
(9,'Irfan','irfan@gmail.com','9876543218','Chennai', '2025-01-09'),
(10,'Janani','janani@gmail.com','9876543219','Vellore', '2025-01-10'),
(11,'Karthik','karthik@gmail.com','9876543220','Chennai', '2025-01-11'),
(12,'Lavanya','lavanya@gmail.com','9876543221','Salem', '2025-01-12'),
(13,'Mani','mani@gmail.com','9876543222','Madurai', '2025-01-13'),
(14,'Naveen','naveen@gmail.com','9876543223','Trichy', '2025-01-14'),
(15,'Oviya','oviya@gmail.com','9876543224','Chennai', '2025-01-15'),
(16,'Praveen','praveen@gmail.com','9876543225','Coimbatore', '2025-01-16'),
(17,'Qureshi','qureshi@gmail.com','9876543226','Madurai', '2025-01-17'),
(18,'Ravi','ravi@gmail.com','9876543227','Chennai', '2025-01-18'),
(19,'Sita','sita@gmail.com','9876543228','Salem', '2025-01-19'),
(20,'Tamil','tamil@gmail.com','9876543229','Trichy', '2025-01-20');
--  Categories (20 values)
INSERT INTO categories VALUES
(1,'Electronics'),
(2,'Fashion'),
(3,'Home Appliances'),
(4,'Books'),
(5,'Sports'),
(6,'Beauty'),
(7,'Toys'),
(8,'Mobiles'),
(9,'Laptops'),
(10,'Furniture'),
(11,'Grocery'),
(12,'Shoes'),
(13,'Accessories'),
(14,'Gaming'),
(15,'Kitchen'),
(16,'Automobile'),
(17,'Fitness'),
(18,'Music'),
(19,'Stationery'),
(20,'Healthcare');
--  Products (20 values)
INSERT INTO products VALUES
(1,'iPhone 14',80000,10,8),
(2,'Samsung Galaxy S23',70000,12,8),
(3,'HP Laptop',55000,8,9),
(4,'Nike Shoes',5000,20,12),
(5,'Wooden Chair',3000,15,10),
(6,'Mixer Grinder',2500,18,3),
(7,'Cricket Bat',1500,25,5),
(8,'T-Shirt',800,30,2),
(9,'Bluetooth Speaker',2000,22,18),
(10,'Novel Book',400,50,4),
(11,'Toy Car',600,40,7),
(12,'Lipstick',300,35,6),
(13,'Shampoo',250,45,6),
(14,'Gaming Mouse',1200,28,14),
(15,'Refrigerator',25000,5,3),
(16,'Microwave',12000,6,3),
(17,'Sofa',18000,7,10),
(18,'Helmet',1500,20,16),
(19,'Watch',2000,30,13),
(20,'Yoga Mat',700,25,17);
--  Orders (20 values)
INSERT INTO orders VALUES
(1,1,'2026-01-01',80000,'Delivered'),
(2,2,'2026-01-02',5000,'Shipped'),
(3,3,'2026-01-03',55000,'Processing'),
(4,4,'2026-01-04',2000,'Delivered'),
(5,5,'2026-01-05',3000,'Shipped'),
(6,6,'2026-01-06',70000,'Delivered'),
(7,7,'2026-01-07',1500,'Processing'),
(8,8,'2026-01-08',800,'Delivered'),
(9,9,'2026-01-09',2500,'Shipped'),
(10,10,'2026-01-10',400,'Delivered'),
(11,11,'2026-01-11',600,'Processing'),
(12,12,'2026-01-12',300,'Delivered'),
(13,13,'2026-01-13',250,'Shipped'),
(14,14,'2026-01-14',1200,'Delivered'),
(15,15,'2026-01-15',25000,'Processing'),
(16,16,'2026-01-16',12000,'Shipped'),
(17,17,'2026-01-17',18000,'Delivered'),
(18,18,'2026-01-18',1500,'Processing'),
(19,19,'2026-01-19',2000,'Delivered'),
(20,20,'2026-01-20',700,'Shipped');
--  Order Items (20 values)
INSERT INTO order_items VALUES
(1,1,1,1,80000),
(2,2,4,1,5000),
(3,3,3,1,55000),
(4,4,9,1,2000),
(5,5,5,1,3000),
(6,6,2,1,70000),
(7,7,7,1,1500),
(8,8,8,1,800),
(9,9,6,1,2500),
(10,10,10,1,400),
(11,11,11,1,600),
(12,12,12,1,300),
(13,13,13,1,250),
(14,14,14,1,1200),
(15,15,15,1,25000),
(16,16,16,1,12000),
(17,17,17,1,18000),
(18,18,18,1,1500),
(19,19,19,1,2000),
(20,20,20,1,700);
--  Payments (20 values)
INSERT INTO payments VALUES
(1,1,'Card','Success','2026-01-01'),
(2,2,'UPI','Success','2026-01-02'),
(3,3,'Cash','Pending','2026-01-03'),
(4,4,'Card','Success','2026-01-04'),
(5,5,'UPI','Success','2026-01-05'),
(6,6,'Card','Success','2026-01-06'),
(7,7,'Cash','Pending','2026-01-07'),
(8,8,'UPI','Success','2026-01-08'),
(9,9,'Card','Success','2026-01-09'),
(10,10,'Cash','Success','2026-01-10'),
(11,11,'UPI','Pending','2026-01-11'),
(12,12,'Card','Success','2026-01-12'),
(13,13,'UPI','Success','2026-01-13'),
(14,14,'Cash','Success','2026-01-14'),
(15,15,'Card','Pending','2026-01-15'),
(16,16,'UPI','Success','2026-01-16'),
(17,17,'Card','Success','2026-01-17'),
(18,18,'Cash','Pending','2026-01-18'),
(19,19,'UPI','Success','2026-01-19'),
(20,20,'Card','Success','2026-01-20');
--  Cart (20 values)
INSERT INTO cart VALUES
(1,1,'2026-01-01'),
(2,2,'2026-01-02'),
(3,3,'2026-01-03'),
(4,4,'2026-01-04'),
(5,5,'2026-01-05'),
(6,6,'2026-01-06'),
(7,7,'2026-01-07'),
(8,8,'2026-01-08'),
(9,9,'2026-01-09'),
(10,10,'2026-01-10'),
(11,11,'2026-01-11'),
(12,12,'2026-01-12'),
(13,13,'2026-01-13'),
(14,14,'2026-01-14'),
(15,15,'2026-01-15'),
(16,16,'2026-01-16'),
(17,17,'2026-01-17'),
(18,18,'2026-01-18'),
(19,19,'2026-01-19'),
(20,20,'2026-01-20');
--  Cart Items (20 values)
INSERT INTO cart_items VALUES
(1,1,1,1),
(2,2,2,1),
(3,3,3,1),
(4,4,4,1),
(5,5,5,1),
(6,6,6,1),
(7,7,7,1),
(8,8,8,1),
(9,9,9,1),
(10,10,10,1),
(11,11,11,1),
(12,12,12,1),
(13,13,13,1),
(14,14,14,1),
(15,15,15,1),
(16,16,16,1),
(17,17,17,1),
(18,18,18,1),
(19,19,19,1),
(20,20,20,1);
--  Reviews (20 values)
INSERT INTO reviews VALUES
(1,1,1,5,'Excellent','2026-01-01'),
(2,2,2,4,'Good','2026-01-02'),
(3,3,3,5,'Best laptop','2026-01-03'),
(4,4,4,4,'Nice shoes','2026-01-04'),
(5,5,5,3,'Average','2026-01-05'),
(6,6,6,5,'Very good','2026-01-06'),
(7,7,7,4,'Nice bat','2026-01-07'),
(8,8,8,5,'Good quality','2026-01-08'),
(9,9,9,4,'Nice speaker','2026-01-09'),
(10,10,10,5,'Good book','2026-01-10'),
(11,11,11,3,'Okay','2026-01-11'),
(12,12,12,4,'Good','2026-01-12'),
(13,13,13,5,'Best shampoo','2026-01-13'),
(14,14,14,5,'Gaming mouse good','2026-01-14'),
(15,15,15,4,'Nice fridge','2026-01-15'),
(16,16,16,5,'Excellent','2026-01-16'),
(17,17,17,4,'Comfortable','2026-01-17'),
(18,18,18,5,'Safe helmet','2026-01-18'),
(19,19,19,4,'Good watch','2026-01-19'),
(20,20,20,5,'Nice mat','2026-01-20');
--  Shipping (20 values)
INSERT INTO shipping VALUES
(1,1,'BlueDart','TRK001','Delivered','2026-01-02'),
(2,2,'DTDC','TRK002','Shipped','2026-01-03'),
(3,3,'FedEx','TRK003','Processing','2026-01-04'),
(4,4,'BlueDart','TRK004','Delivered','2026-01-05'),
(5,5,'DTDC','TRK005','Shipped','2026-01-06'),
(6,6,'FedEx','TRK006','Delivered','2026-01-07'),
(7,7,'BlueDart','TRK007','Processing','2026-01-08'),
(8,8,'DTDC','TRK008','Delivered','2026-01-09'),
(9,9,'FedEx','TRK009','Shipped','2026-01-10'),
(10,10,'BlueDart','TRK010','Delivered','2026-01-11'),
(11,11,'DTDC','TRK011','Processing','2026-01-12'),
(12,12,'FedEx','TRK012','Delivered','2026-01-13'),
(13,13,'BlueDart','TRK013','Shipped','2026-01-14'),
(14,14,'DTDC','TRK014','Delivered','2026-01-15'),
(15,15,'FedEx','TRK015','Processing','2026-01-16'),
(16,16,'BlueDart','TRK016','Shipped','2026-01-17'),
(17,17,'DTDC','TRK017','Delivered','2026-01-18'),
(18,18,'FedEx','TRK018','Processing','2026-01-19'),
(19,19,'BlueDart','TRK019','Delivered','2026-01-20'),
(20,20,'DTDC','TRK020','Shipped','2026-01-21');






--  Customers (21–30)
INSERT INTO customers VALUES
(21,'Vikram','vikram@gmail.com','9876543230','Chennai','2025-02-01'),
(22,'Ajay','ajay@gmail.com','9876543231','Madurai','2025-02-02'),
(23,'Bhavya','bhavya@gmail.com','9876543232','Coimbatore','2025-02-03'),
(24,'Chitra','chitra@gmail.com','9876543233','Salem','2025-02-04'),
(25,'Dinesh','dinesh@gmail.com','9876543234','Trichy','2025-02-05'),
(26,'Ezhil','ezhil@gmail.com','9876543235','Chennai','2025-02-06'),
(27,'Fathima','fathima@gmail.com','9876543236','Madurai','2025-02-07'),
(28,'Ganesh','ganesh@gmail.com','9876543237','Vellore','2025-02-08'),
(29,'Hema','hema@gmail.com','9876543238','Salem','2025-02-09'),
(30,'Imran','imran@gmail.com','9876543239','Trichy','2025-02-10');
--  Categories (21–30)
INSERT INTO categories VALUES
(21,'Pet Care'),
(22,'Office Supplies'),
(23,'Travel'),
(24,'Baby Products'),
(25,'Perfumes'),
(26,'Skin Care'),
(27,'Cameras'),
(28,'Smart Devices'),
(29,'Jewellery'),
(30,'Gardening');
--  Products (21–30)
INSERT INTO products VALUES
(21,'Dog Food',1200,40,21),
(22,'Office Chair',4500,15,22),
(23,'Travel Bag',2000,25,23),
(24,'Baby Diapers',900,50,24),
(25,'Perfume Spray',1500,30,25),
(26,'Face Cream',800,35,26),
(27,'DSLR Camera',45000,10,27),
(28,'Smart Watch',3500,20,28),
(29,'Gold Ring',25000,8,29),
(30,'Garden Tools Set',1800,18,30);
--  Orders (21–30)
INSERT INTO orders VALUES
(21,21,'2026-01-21',1200,'Delivered'),
(22,22,'2026-01-22',4500,'Shipped'),
(23,23,'2026-01-23',2000,'Processing'),
(24,24,'2026-01-24',900,'Delivered'),
(25,25,'2026-01-25',1500,'Shipped'),
(26,26,'2026-01-26',800,'Delivered'),
(27,27,'2026-01-27',45000,'Processing'),
(28,28,'2026-01-28',3500,'Shipped'),
(29,29,'2026-01-29',25000,'Delivered'),
(30,30,'2026-01-30',1800,'Processing');
--  Order Items (21–30)
INSERT INTO order_items VALUES
(21,21,21,1,1200),
(22,22,22,1,4500),
(23,23,23,1,2000),
(24,24,24,1,900),
(25,25,25,1,1500),
(26,26,26,1,800),
(27,27,27,1,45000),
(28,28,28,1,3500),
(29,29,29,1,25000),
(30,30,30,1,1800);
--  Payments (21–30)
INSERT INTO payments VALUES
(21,21,'UPI','Success','2026-01-21'),
(22,22,'Card','Success','2026-01-22'),
(23,23,'Cash','Pending','2026-01-23'),
(24,24,'UPI','Success','2026-01-24'),
(25,25,'Card','Success','2026-01-25'),
(26,26,'Cash','Success','2026-01-26'),
(27,27,'UPI','Pending','2026-01-27'),
(28,28,'Card','Success','2026-01-28'),
(29,29,'Cash','Success','2026-01-29'),
(30,30,'UPI','Pending','2026-01-30');
--  Cart (21–30)
INSERT INTO cart VALUES
(21,21,'2026-01-21'),
(22,22,'2026-01-22'),
(23,23,'2026-01-23'),
(24,24,'2026-01-24'),
(25,25,'2026-01-25'),
(26,26,'2026-01-26'),
(27,27,'2026-01-27'),
(28,28,'2026-01-28'),
(29,29,'2026-01-29'),
(30,30,'2026-01-30');
--  Cart Items (21–30)
INSERT INTO cart_items VALUES
(21,21,21,1),
(22,22,22,1),
(23,23,23,1),
(24,24,24,1),
(25,25,25,1),
(26,26,26,1),
(27,27,27,1),
(28,28,28,1),
(29,29,29,1),
(30,30,30,1);
--  Reviews (21–30)
INSERT INTO reviews VALUES
(21,21,21,5,'Nice product','2026-01-21'),
(22,22,22,4,'Good quality','2026-01-22'),
(23,23,23,5,'Very useful','2026-01-23'),
(24,24,24,4,'Good','2026-01-24'),
(25,25,25,5,'Excellent','2026-01-25'),
(26,26,26,4,'Nice','2026-01-26'),
(27,27,27,5,'Best camera','2026-01-27'),
(28,28,28,4,'Good watch','2026-01-28'),
(29,29,29,5,'Excellent ring','2026-01-29'),
(30,30,30,4,'Nice set','2026-01-30');
--  Shipping (21–30)
INSERT INTO shipping VALUES
(21,21,'BlueDart','TRK021','Delivered','2026-01-22'),
(22,22,'DTDC','TRK022','Shipped','2026-01-23'),
(23,23,'FedEx','TRK023','Processing','2026-01-24'),
(24,24,'BlueDart','TRK024','Delivered','2026-01-25'),
(25,25,'DTDC','TRK025','Shipped','2026-01-26'),
(26,26,'FedEx','TRK026','Delivered','2026-01-27'),
(27,27,'BlueDart','TRK027','Processing','2026-01-28'),
(28,28,'DTDC','TRK028','Delivered','2026-01-29'),
(29,29,'FedEx','TRK029','Shipped','2026-01-30'),
(30,30,'BlueDart','TRK030','Delivered','2026-01-31');







--  Customers (31–50)
INSERT INTO customers VALUES
(31,'John','john@gmail.com','9876543240','Chennai','2025-02-11'),
(32,'Kavya','kavya@gmail.com','9876543241','Madurai','2025-02-12'),
(33,'Logesh','logesh@gmail.com','9876543242','Coimbatore','2025-02-13'),
(34,'Meena','meena@gmail.com','9876543243','Salem','2025-02-14'),
(35,'Nithya','nithya@gmail.com','9876543244','Trichy','2025-02-15'),
(36,'Omprakash','om@gmail.com','9876543245','Chennai','2025-02-16'),
(37,'Priya','priya@gmail.com','9876543246','Madurai','2025-02-17'),
(38,'Ramesh','ramesh@gmail.com','9876543247','Vellore','2025-02-18'),
(39,'Sanjay','sanjay@gmail.com','9876543248','Salem','2025-02-19'),
(40,'Tharun','tharun@gmail.com','9876543249','Trichy','2025-02-20'),
(41,'Uma','uma@gmail.com','9876543250','Chennai','2025-02-21'),
(42,'Varun','varun@gmail.com','9876543251','Madurai','2025-02-22'),
(43,'Wahid','wahid@gmail.com','9876543252','Coimbatore','2025-02-23'),
(44,'Xavier','xavier@gmail.com','9876543253','Salem','2025-02-24'),
(45,'Yamini','yamini@gmail.com','9876543254','Trichy','2025-02-25'),
(46,'Zoya','zoya@gmail.com','9876543255','Chennai','2025-02-26'),
(47,'Arvind','arvind@gmail.com','9876543256','Madurai','2025-02-27'),
(48,'Bharath','bharath@gmail.com','9876543257','Vellore','2025-02-28'),
(49,'Chandru','chandru@gmail.com','9876543258','Salem','2025-03-01'),
(50,'Divya','divya@gmail.com','9876543259','Trichy','2025-03-02');
-- Categories (31–50)
INSERT INTO categories VALUES
(31,'Books'),
(32,'Electronics Gadgets'),
(33,'Clothing'),
(34,'Beauty Products'),
(35,'Kitchen Tools'),
(36,'Sports Gear'),
(37,'Mobile Accessories'),
(38,'Laptop Accessories'),
(39,'Furniture Items'),
(40,'Home Decor'),
(41,'Automotive Parts'),
(42,'Fitness Equipment'),
(43,'Stationery Items'),
(44,'Kids Toys'),
(45,'Pet Supplies'),
(46,'Health Care'),
(47,'Gaming Accessories'),
(48,'Jewellery'),
(49,'Garden Tools'),
(50,'Travel Essentials');
--  Products (31–50)
INSERT INTO products VALUES
(31,'Notebook Set',200,60,43),
(32,'Wireless Earbuds',2500,40,37),
(33,'Tablet',15000,15,32),
(34,'Formal Shirt',1200,30,33),
(35,'Lip Balm',150,50,34),
(36,'Knife Set',1000,25,35),
(37,'Football',800,20,36),
(38,'Phone Charger',500,45,37),
(39,'Laptop Bag',1800,35,38),
(40,'Wall Clock',900,25,40),
(41,'Car Vacuum Cleaner',3000,12,41),
(42,'Treadmill',25000,8,42),
(43,'Pen Set',100,80,43),
(44,'Soft Toy Bear',700,40,44),
(45,'Dog Collar',400,30,45),
(46,'Vitamin Tablets',600,55,46),
(47,'Gaming Keyboard',2200,20,47),
(48,'Gold Chain',30000,10,48),
(49,'Garden Hose',900,18,49),
(50,'Travel Pillow',500,28,50);
--  Orders (31–50)
INSERT INTO orders VALUES
(31,31,'2026-02-01',200,'Delivered'),
(32,32,'2026-02-02',2500,'Shipped'),
(33,33,'2026-02-03',15000,'Processing'),
(34,34,'2026-02-04',1200,'Delivered'),
(35,35,'2026-02-05',150,'Shipped'),
(36,36,'2026-02-06',1000,'Delivered'),
(37,37,'2026-02-07',800,'Processing'),
(38,38,'2026-02-08',500,'Shipped'),
(39,39,'2026-02-09',1800,'Delivered'),
(40,40,'2026-02-10',900,'Processing'),
(41,41,'2026-02-11',3000,'Shipped'),
(42,42,'2026-02-12',25000,'Delivered'),
(43,43,'2026-02-13',100,'Processing'),
(44,44,'2026-02-14',700,'Shipped'),
(45,45,'2026-02-15',400,'Delivered'),
(46,46,'2026-02-16',600,'Processing'),
(47,47,'2026-02-17',2200,'Shipped'),
(48,48,'2026-02-18',30000,'Delivered'),
(49,49,'2026-02-19',900,'Processing'),
(50,50,'2026-02-20',500,'Shipped');
--  Order Items (31–50)
INSERT INTO order_items VALUES
(31,31,31,1,200),
(32,32,32,1,2500),
(33,33,33,1,15000),
(34,34,34,1,1200),
(35,35,35,1,150),
(36,36,36,1,1000),
(37,37,37,1,800),
(38,38,38,1,500),
(39,39,39,1,1800),
(40,40,40,1,900),
(41,41,41,1,3000),
(42,42,42,1,25000),
(43,43,43,1,100),
(44,44,44,1,700),
(45,45,45,1,400),
(46,46,46,1,600),
(47,47,47,1,2200),
(48,48,48,1,30000),
(49,49,49,1,900),
(50,50,50,1,500);
--  Payments (31–50)
INSERT INTO payments VALUES
(31,31,'UPI','Success','2026-02-01'),
(32,32,'Card','Success','2026-02-02'),
(33,33,'Cash','Pending','2026-02-03'),
(34,34,'UPI','Success','2026-02-04'),
(35,35,'Card','Success','2026-02-05'),
(36,36,'Cash','Success','2026-02-06'),
(37,37,'UPI','Pending','2026-02-07'),
(38,38,'Card','Success','2026-02-08'),
(39,39,'Cash','Success','2026-02-09'),
(40,40,'UPI','Pending','2026-02-10'),
(41,41,'Card','Success','2026-02-11'),
(42,42,'UPI','Success','2026-02-12'),
(43,43,'Cash','Pending','2026-02-13'),
(44,44,'Card','Success','2026-02-14'),
(45,45,'UPI','Success','2026-02-15'),
(46,46,'Cash','Success','2026-02-16'),
(47,47,'Card','Success','2026-02-17'),
(48,48,'UPI','Success','2026-02-18'),
(49,49,'Cash','Pending','2026-02-19'),
(50,50,'Card','Success','2026-02-20');
--  Cart (31–50)
INSERT INTO cart VALUES
(31,31,'2026-02-01'),
(32,32,'2026-02-02'),
(33,33,'2026-02-03'),
(34,34,'2026-02-04'),
(35,35,'2026-02-05'),
(36,36,'2026-02-06'),
(37,37,'2026-02-07'),
(38,38,'2026-02-08'),
(39,39,'2026-02-09'),
(40,40,'2026-02-10'),
(41,41,'2026-02-11'),
(42,42,'2026-02-12'),
(43,43,'2026-02-13'),
(44,44,'2026-02-14'),
(45,45,'2026-02-15'),
(46,46,'2026-02-16'),
(47,47,'2026-02-17'),
(48,48,'2026-02-18'),
(49,49,'2026-02-19'),
(50,50,'2026-02-20');
--  Cart Items (31–50)
INSERT INTO cart_items VALUES
(31,31,31,1),
(32,32,32,1),
(33,33,33,1),
(34,34,34,1),
(35,35,35,1),
(36,36,36,1),
(37,37,37,1),
(38,38,38,1),
(39,39,39,1),
(40,40,40,1),
(41,41,41,1),
(42,42,42,1),
(43,43,43,1),
(44,44,44,1),
(45,45,45,1),
(46,46,46,1),
(47,47,47,1),
(48,48,48,1),
(49,49,49,1),
(50,50,50,1);
-- Reviews (31–50)
INSERT INTO reviews VALUES
(31,31,31,5,'Good','2026-02-01'),
(32,32,32,4,'Nice','2026-02-02'),
(33,33,33,5,'Excellent','2026-02-03'),
(34,34,34,4,'Good','2026-02-04'),
(35,35,35,3,'Average','2026-02-05'),
(36,36,36,5,'Best','2026-02-06'),
(37,37,37,4,'Nice','2026-02-07'),
(38,38,38,5,'Great','2026-02-08'),
(39,39,39,4,'Good','2026-02-09'),
(40,40,40,5,'Excellent','2026-02-10'),
(41,41,41,4,'Nice','2026-02-11'),
(42,42,42,5,'Best product','2026-02-12'),
(43,43,43,4,'Good','2026-02-13'),
(44,44,44,5,'Nice toy','2026-02-14'),
(45,45,45,4,'Good','2026-02-15'),
(46,46,46,5,'Excellent','2026-02-16'),
(47,47,47,5,'Great keyboard','2026-02-17'),
(48,48,48,5,'Premium','2026-02-18'),
(49,49,49,4,'Nice tool','2026-02-19'),
(50,50,50,5,'Comfortable','2026-02-20');
--  Shipping (31–50)
INSERT INTO shipping VALUES
(31,31,'BlueDart','TRK031','Delivered','2026-02-02'),
(32,32,'DTDC','TRK032','Shipped','2026-02-03'),
(33,33,'FedEx','TRK033','Processing','2026-02-04'),
(34,34,'BlueDart','TRK034','Delivered','2026-02-05'),
(35,35,'DTDC','TRK035','Shipped','2026-02-06'),
(36,36,'FedEx','TRK036','Delivered','2026-02-07'),
(37,37,'BlueDart','TRK037','Processing','2026-02-08'),
(38,38,'DTDC','TRK038','Delivered','2026-02-09'),
(39,39,'FedEx','TRK039','Shipped','2026-02-10'),
(40,40,'BlueDart','TRK040','Delivered','2026-02-11'),
(41,41,'DTDC','TRK041','Processing','2026-02-12'),
(42,42,'FedEx','TRK042','Delivered','2026-02-13'),
(43,43,'BlueDart','TRK043','Shipped','2026-02-14'),
(44,44,'DTDC','TRK044','Delivered','2026-02-15'),
(45,45,'FedEx','TRK045','Processing','2026-02-16'),
(46,46,'BlueDart','TRK046','Shipped','2026-02-17'),
(47,47,'DTDC','TRK047','Delivered','2026-02-18'),
(48,48,'FedEx','TRK048','Delivered','2026-02-19'),
(49,49,'BlueDart','TRK049','Processing','2026-02-20'),
(50,50,'DTDC','TRK050','Shipped','2026-02-21');










-- 1. Show all customers
SELECT * FROM customers;
-- 2. Show all products
SELECT * FROM products;
-- 3. Show all orders
SELECT * FROM orders;
-- 4. Show products with price > 5000
SELECT * FROM products WHERE price > 5000;
-- 5. Show customers from Chennai
SELECT * FROM customers WHERE address = 'Chennai';
-- 6. Show orders with status 'Delivered'
SELECT * FROM orders WHERE status = 'Delivered';
-- 7. Show products in stock > 20
SELECT * FROM products WHERE stock > 20;
-- 8. Show all payments with status Success
SELECT * FROM payments WHERE payment_status = 'Success';
-- 9. Show reviews with rating 5
SELECT * FROM reviews WHERE rating = 5;
-- 10. Show cart items
SELECT * FROM cart_items;
-- 11. Customer orders
SELECT c.name, o.order_id, o.total_amount
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id;
-- 12. Order with payment details
SELECT o.order_id, p.payment_method, p.payment_status
FROM orders o
JOIN payments p ON o.order_id = p.order_id;
-- 13. Product with category
SELECT p.product_name, c.category_name
FROM products p
JOIN categories c ON p.category_id = c.category_id;
-- 14. Order items with product name
SELECT oi.order_id, p.product_name, oi.quantity
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id;
-- 15. Customer reviews with product
SELECT c.name, p.product_name, r.rating
FROM reviews r
JOIN customers c ON r.customer_id = c.customer_id
JOIN products p ON r.product_id = p.product_id;
-- 16. Shipping details with order
SELECT o.order_id, s.courier_name, s.delivery_status
FROM orders o
JOIN shipping s ON o.order_id = s.order_id;
-- 17. Cart with product details
SELECT ci.cart_id, p.product_name, ci.quantity
FROM cart_items ci
JOIN products p ON ci.product_id = p.product_id;
-- 18. Customer cart details
SELECT c.name, cart.cart_id
FROM customers c
JOIN cart ON c.customer_id = cart.customer_id;
-- 19. Orders with customer name + status
SELECT c.name, o.order_id, o.status
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id;
-- 20. Products never ordered (LEFT JOIN)
SELECT p.product_name
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
WHERE oi.product_id IS NULL;

-- 21. Total orders per customer
SELECT customer_id, COUNT(*) AS total_orders
FROM orders
GROUP BY customer_id;
-- 22. Total revenue
SELECT SUM(total_amount) AS total_revenue
FROM orders;
-- 23. Average order amount
SELECT AVG(total_amount) AS avg_order_value
FROM orders;
-- 24. Total products in each category
SELECT category_id, COUNT(*) AS total_products
FROM products
GROUP BY category_id;
-- 25. Total quantity sold per product
SELECT product_id, SUM(quantity) AS total_sold
FROM order_items
GROUP BY product_id;
-- 26. Highest selling product
SELECT product_id, SUM(quantity) AS total_sold
FROM order_items
GROUP BY product_id
ORDER BY total_sold DESC
LIMIT 1;
-- 27. Payment method usage count
SELECT payment_method, COUNT(*) AS total
FROM payments
GROUP BY payment_method;
-- 28. Orders by status count
SELECT status, COUNT(*) AS total_orders
FROM orders
GROUP BY status;
-- 29. Top rated products
SELECT product_id, AVG(rating) AS avg_rating
FROM reviews
GROUP BY product_id
ORDER BY avg_rating DESC;
-- 30. Total revenue per customer
SELECT customer_id, SUM(total_amount) AS total_spent
FROM orders
GROUP BY customer_id
ORDER BY total_spent DESC;


