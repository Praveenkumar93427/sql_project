-- CRUD OPERATION
---------------------
-- CREATE,READ,UPDATE,DELETE

-- -- table creation
------------------------
-- create table employee_details (id int,name varchar(200),email varchar(200),
--                                location varchar(50));


-- -- fetch  (or) get table
---------------------------------------------

-- select * from employee_details;
-- select id,name from employee_details where id=10;


-- insert values
-------------------


-- insert into employee_details(id,name,email.location) 
-- values (001,'praveen','praveen123@gmail','tindivanam');


-- insert into employee_details(id,name,email,location)
-- values (002,'krishna','krishna420@gmail.com','chennai'),
-- (003,'muthu','muthu777@gmail.com','chennai');



-- UPDATE
--------------

-- update employee_details set location ='tindivanam' where id =3;

-- update employee set salary='101000' where id =2

-- select * from employee;


--DELETE
-------------------


-- delete from employee_details where id = 3;



-- sort
---------

-- select * from employee_details order by id asc;

-- select * from employee_details order by id desc;




-- alter
----------

-- alter table employee_details rename to employee;


-- alter table employee add column salary int;


-- alter table employee rename  column name to username;


-- alter table employee alter column salary type varchar(20);



-- remove,clear,delete


-- delete from employee where id=2; --remove

-- truncate table employee;  --clear

-- drop table employee; --delete

-- not null
------------------------

-- create table person(id int not null, lastname varchar(100),
--                     firstame varchar(100),age int,city varchar(50) )

-- insert into person (id ,city,age)
-- values (1,'chennai',15)

-- select * from person


-- alter table person alter column firstame drop not null;

-- insert into person (id ,city,age)
-- values (2,'chennai',15)


-- alter table person alter column firstame set not null;

-- update person set firstame ='b26' where id=2


-- update person set id=3 where id=2

-- alter table person alter column firstame set not null;

-- update person set id=2 where id=3

-- select * from person


-- unique
-------------

-- create table product_details(id int not null,product_name varchar(100) not null,
--                              product_description varchar(22),
-- 							 constraint p_name_unique unique (product_name))

-- select * from product_details

-- insert into product_details
-- values(1,'mobile','phones')


-- alter table product_details drop constraint p_name_unique

-- alter table product_details add constraint product_name_unique unique(product_name)
   

-- update product_details set id=2 where id=1

-- update product_details set product_name='laptop' where id=2




-- primary key
-- id column is 



-- aggregate function
----------------------------

-- select max(salary) as highest_salary from employee
-- select min(salary) as highest_salary from employee
-- select sum(salary) as highest_salary from employee
-- select avg(salary) as highest_salary from employee



--   sub query is also known as helper query
-- -----------------------------------------------------------


-- create table salary_details (id int,name varchar(200),salary decimal(10,2));


-- select * from salary_details;


-- INSERT INTO salary_details (id, name, salary) VALUES
-- (1, 'Arun', 25000.00),
-- (2, 'Priya', 32000.50),
-- (3, 'Karthik', 28000.75),
-- (4, 'Divya', 35000.00),
-- (5, 'Rahul', 40000.25),
-- (6, 'Sneha', 29000.00),
-- (7, 'Vijay', 45000.50),
-- (8, 'Anitha', 38000.75),
-- (9, 'Suresh', 31000.00),
-- (10, 'Meena', 42000.25);


-- select name from salary_details where salary in
-- (select max(salary) from salary_details);

-- select name from salary_details where salary in
-- (select max(salary) from salary_details where salary<(select max(salary) from salary_details));

-- select name from salary_details where salary in
-- (select max(salary) from salary_details where salary<(select max(salary) from salary_details 
-- where salary<(select max(salary) from salary_details)));






-- create table student_result (id int,name varchar(100),percent decimal(3,1))

-- insert into student_result (id,name,percent) values
-- (1, 'Arun', 73),
-- (2, 'Priya', 69),
-- (3, 'Karthik', 75),
-- (4, 'Divya', 10),
-- (5, 'Rahul', 25),
-- (6, 'Sneha', 57),
-- (7, 'Vijay', 50),
-- (8, 'Anitha', 75),
-- (9, 'Suresh', 31),
-- (10, 'Meena', 25);

-- select * from  student_result


-- select name,percent from student_result where  percent>=70



-- joins
----------------
-- inner join
-- left join
-- right join
-- outer join






-- inner join
-- ----------------


-- create table customer_table (id int primary key,customer_name varchar(22));


-- create table products_table (id int primary key , product_name varchar(22),product_price int);


-- create table order_table (id int ,product_id int , customer_id int ,quantity int,
--              constraint p_fk_id foreign key (product_id) references products_table(id),
-- 			 constraint c_fk_id foreign key (customer_id) references customer_table(id));


-- -- datas

-- insert into customer_table values (7,'muthu'),(2,'arun'),(3,'bharathi'),(4,'kayal'),(5,'rahul');

-- insert into customer_table values(1,'nathan')

-- insert into products_table values (1,'lunch box',100),(2,'laptop',50000),(3,'chairs',1000),(4,'tables',500),
--                                  (5,'television',12000);

-- insert into products_table values (6,'mobile',20000)

-- insert into order_table values (1,2,7,2),(2,2,2,1),(3,3,3,5),(4,1,4,6),(5,4,5,7),(6,5,2,2),(7,2,3,10);



-- select * from customer_table order by id asc
-- select * from products_table order by id asc
-- select * from order_table order by id asc



-- select o.id as order_id,c.customer_name,p.product_name,o.quantity,p.product_price
-- from customer_table c inner join order_table o on o.customer_id=c.id inner join
-- products_table p on o.product_id=p.id



-- select o.id as order_id,c.customer_name,p.product_name,o.quantity,p.product_price
-- from customer_table c left join order_table o on o.customer_id=c.id left join
-- products_table p on o.product_id=p.id



-- select o.id as order_id,c.customer_name,p.product_name,o.quantity,p.product_price
-- from customer_table c inner join order_table o on o.customer_id=c.id right join
-- products_table p on o.product_id=p.id






