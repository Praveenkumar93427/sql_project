CREATE TABLE product_details (
    id INT NOT NULL,
    product_name VARCHAR(100) UNIQUE NOT NULL,
    product_price NUMERIC(10,2) NOT NULL,
    product_description TEXT
);





INSERT INTO product_details
(id, product_name, product_price, product_description)
VALUES
(1,'Laptop',55000,'Dell Laptop'),
(2,'Mouse',500,'Wireless Mouse'),
(3,'Keyboard',1200,'Mechanical Keyboard'),
(4,'Monitor',15000,'24 Inch Monitor'),
(5,'Printer',8000,'Laser Printer'),
(6,'Scanner',6000,'Document Scanner'),
(7,'Speaker',2500,'Bluetooth Speaker'),
(8,'Headphone',1800,'Gaming Headphone'),
(9,'Webcam',2200,'HD Webcam'),
(10,'Router',3500,'WiFi Router'),
(11,'SSD',4500,'512GB SSD'),
(12,'Pendrive',700,'64GB USB Drive'),
(13,'Tablet',18000,'Android Tablet'),
(14,'Smartwatch',4000,'Fitness Watch'),
(15,'Mobile',25000,'Android Phone'),
(16,'Power Bank',1200,'10000mAh Power Bank'),
(17,'Charger',800,'Fast Charger'),
(18,'Camera',45000,'DSLR Camera'),
(19,'Microphone',3000,'USB Microphone'),
(20,'Projector',30000,'LED Projector');




select * from product_details




ALTER TABLE product_details
ADD COLUMN product_rating INT;

UPDATE product_details
SET product_rating = 5;

ALTER TABLE product_details
ALTER COLUMN product_rating SET NOT NULL;








ALTER TABLE product_details
ADD COLUMN stock_quantity INT;

UPDATE product_details
SET stock_quantity = 100;

ALTER TABLE product_details
ALTER COLUMN stock_quantity SET NOT NULL;






ALTER TABLE product_details
ADD COLUMN product_code VARCHAR(20);

update product_details set product_code='p20'
where id =20

ALTER TABLE product_details
ALTER COLUMN product_code SET NOT NULL;

ALTER TABLE product_details
ADD CONSTRAINT product_code_unique UNIQUE(product_code);