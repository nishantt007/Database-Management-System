create table merchant
(
M_id char(2) PRIMARY KEY,
M_Name varchar(20),
Rating numeric(1,1)
check(rating<=5.0)
);

 Alter table merchant
 modify rating numeric(2,1);

create table category
( 
category_id char(2) PRIMARY KEY,
category varchar(20)
);

create table product
(
 Product_id char(3) PRIMARY KEY, 
 Product varchar(100), 
 Amount numeric(7,2), 
 Quantity_remaining int, 
 Category_id char(2), 
 M_id char(2)
);

alter table product
add constraint Quantity_remaining check(quantity_remaining>0);

create table Customer 
(
 Customer_id char(3) PRIMARY KEY, 
 Name varchar(20), 
 Password int NOT NULL
);

create table Orders
(
 Order_id char(3)PRIMARY KEY, 
 Customer_id char(3), 
 Amount numeric(7,2), 
 DATE_ DATE DEFAULT(CURRENT_DATE), 
 Time TIMESTAMP DEFAULT(CURRENT_TIMESTAMP)
 );
 
 create table order_products
(
 Order_id char(3)PRIMARY KEY,
 Product_id char(3),
 quantity int,
 M_id char(2),
 Original_amount numeric(7,2),
 Discount numeric(7,2) default 0,
 product_rating numeric(2,1)
);

insert into merchant values('1S','Abhay',3.3);
insert into merchant values('2S','Priya',1);
insert into merchant values('3S','Kishan',4.8);
insert into merchant values('4S','Vicky',4.3);
insert into merchant values('5S','Sneha',3.6);
insert into merchant values('6S','Pushpa',2.8);

insert into category values('1C','Books');
insert into category values('2C','Footwear');
insert into category values('3C','Home Decor');
insert into category values('4C','Accessories');

insert into product values('1P','The Programming language of ORACLE',350,4,'1C','1S');
insert into product values('2P','Nike White shoes',7000,2,'2C','3S');
insert into product values('3P','White Lamp',800,3,'3C','5S');
insert into product values('4P','Antique Silver Earrings',400,7,'4C','2S');
insert into product values('5P','Antique Silver Bracelet',700,5,'4C','6S');
insert into product values('6P','Catwalk leather flats',1599,3,'2C','4S');
insert into product values('7P','Introduction to Java',650,8,'1C','5S');
insert into product values('8P','Portico King size bedsheet',1999,1,'3C','1S');
insert into product values('9P','Book rack',999,7,'3C','4S');
insert into product values('10P','Artificial Intelligence,3rd Edition',570,9,'1C','2S');
insert into product values('11P','Introduction to python',630,10,'1C','5S');

insert into Customer VALUES('1B','Aman', '1234');
insert into Customer VALUES('2B','Aniket', '5678');
insert into Customer VALUES('3B','Anurag', '9101');
insert into Customer VALUES('4B','Arvind', '1121');
insert into Customer VALUES('5B','Ashutosh', '3141');
insert into Customer VALUES('6B','Avinash', '5161');
insert into Customer VALUES('7B','Bhargav', '7181');
insert into Customer VALUES('8B','Dhariya', '9202');
insert into Customer VALUES('9B','Fathima', '1222');
insert into Customer VALUES('10B','Hritik', '3242');

insert into orders values('1O','4B',1300,'12-Mar-2022','12-Mar-2022 2:00:00');
insert into orders values('2O','7B',800,'19-Mar-2022','19-Mar-2022 3:00:00');
insert into orders values('3O','5B',1998,'31-Dec-2021','31-Dec-2021 9:00:00');
insert into orders values('4O','5B',1998,'19-Mar-2022','19-Mar-2022 2:00:00');
insert into orders values('5O','1B',650,DEFAULT,DEFAULT);
insert into orders values('6O','2B',700,DEFAULT,DEFAULT);
insert into orders values('7O','8B',400,'3-Feb-2022','3-Feb-2022 6:00:00');
insert into orders values('8O','8B',800,'4-Mar-2022','4-Mar-2022 2:00:00');
insert into orders values('9O','4B',1140,'15-Mar-2022','15-Mar-2022 2:40:00');

insert into order_products values('1O','6P',1,'4S',1599,299,3);
insert into order_products values('2O','4P',2,'2S',800,default,3.8);
insert into order_products values('3O','9P',2,'4S',1998,default,3.9);
insert into order_products values('4O','9P',2,'4S',1998,default,4);
insert into order_products values('5O','7P',1,'5S',650,default,4.4);
insert into order_products values('6O','5P',1,'6S',700,default,4.8);
insert into order_products values('7O','4P',1,'2S',400,default,4.9);
insert into order_products values('8O','10P',2,'2S',800,340,2);
insert into order_products values('9O','11P',1,'5S',1140,299,1);

select*from MERCHANT;
select*from CATEGORY;
select*from PRODUCT;
select*from CUSTOMER;
select*from ORDERS;
select*from ORDER_PRODUCTS;

select*from order_products,product where product.product_id = order_products.product_id and order_products.quantity = (select min(quantity) from order_products);

insert into merchant values('7S','Salman',4.1);
delete from merchant where M_ID = '7S'; 
select*from merchant where M_ID = '7S';

insert into product values('12P','pillows',3000,2,'3C','7S');
select*from product where M_ID = '7S';

insert into category values('5C','hand-wash');
select*from category where category_id = '5C';

select product.product_id,product.product,product.amount from product where product_id not in ( select product_id from order_products);

select m_id,M_name,rating from merchant where merchant.m_id not IN (SELECT ORDER_PRODUCTS.m_id from order_products NATURAL JOIN orders WHERE orders.date_ <> CURRENT_DATE);

select * from product where product_id not in (select product_id from order_products);

SELECT*FROM MERCHANT WHERE RATING = (SELECT MAX(RATING) FROM MERCHANT);

select * from product where product_id not in (select product_id from order_products);

select a.customer_id from orders a , orders b where a.customer_id = b.customer_id and MONTHS_BETWEEN(a.date_,b.date_) in(4,-4);

select product from product where quantity_remaining <=5;

alter table merchant add address varchar(100);

create table Old_orders as (select * from orders where rownum = 0 );
select*from old_orders;

insert into old_orders select * from orders where EXTRACT(YEAR FROM orders.date_) < EXTRACT(YEAR FROM CURRENT_DATE);
select*from old_orders;