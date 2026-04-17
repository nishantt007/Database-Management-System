--1. Create a cursor to fetch the count of customers and sellers.
set serveroutput on
/
DECLARE
CURSOR CUR IS SELECT count(distinct m_id) Seller_Num, count(distinct customer_id) Customer_Num from merchant,customer;
count_information CUR%ROWTYPE;
BEGIN
OPEN CUR;
FETCH CUR INTO count_information;
dbms_output.put_line('Number of Sellers: '||count_information.Seller_Num);
dbms_output.new_line;
dbms_output.put_line('Number of Customers: '||count_information.Customer_Num);
END;
/
set serveroutput off


--2. Create a cursor to display all the product details with rating more than 4.5.
set serveroutput on
/
DECLARE
p_id PRODUCT.PRODUCT_ID%TYPE;
name PRODUCT.PRODUCT%TYPE;
price PRODUCT.AMOUNT%TYPE;
qty_remaining PRODUCT.QUANTITY_REMAINING%TYPE;
cat_id product.category_id%TYPE;
merchant_id PRODUCT.m_id%TYPE;
rating product.rating%TYPE;
CURSOR CUR IS select * from product;
BEGIN
OPEN CUR;
LOOP

FETCH CUR INTO p_id,name,price,qty_remaining,cat_id,merchant_id,rating;
EXIT WHEN CUR%notfound;
IF ( rating > 4.5) THEN
 dbms_output.put_line(p_id||' '||name||' '||price||' '||qty_remaining||' '||cat_id||' '||merchant_id||' '||rating);
END IF;
END LOOP;
CLOSE CUR;
END;
/
set serveroutput off


--3. Create a cursor to display all the products category wise.
set serveroutput on
DECLARE
p_id PRODUCT.PRODUCT_ID%TYPE;
name PRODUCT.PRODUCT%TYPE;
price PRODUCT.AMOUNT%TYPE;
qty_remaining PRODUCT.QUANTITY_REMAINING%TYPE;
cat_id product.category_id%TYPE;
merchant_id PRODUCT.m_id%TYPE;
rating product.rating%TYPE;
CURSOR C is SELECT * FROM PRODUCT order by category_id;
BEGIN
OPEN C;
LOOP
FETCH C INTO p_id,name,price,qty_remaining,cat_id,merchant_id,rating;
EXIT WHEN C%notfound;
 dbms_output.put_line(p_id||' '||name||' '||price||' '||qty_remaining||' '||cat_id||' '||merchant_id||' '||rating);
END LOOP;
CLOSE C;
END;
/
set serveroutput off


--4. Display Seller ID, Seller name and Rating of all employees using cursors.
set serveroutput on
/
DECLARE
m_id merchant.m_id%TYPE;
NAME merchant.m_name%TYPE;
rating merchant.rating%TYPE;
CURSOR CUR IS SELECT m_id,m_name,rating FROM MERCHANT;
BEGIN
OPEN CUR;
LOOP
FETCH CUR INTO m_id,name,rating;
EXIT WHEN CUR%notfound;
  dbms_output.put_line(m_id||' '||name||' '||rating);
END LOOP;
CLOSE CUR;
END;
/
set serveroutput off


--5. Display Product details having highest Amount using cursor.
set serveroutput on
DECLARE
p_id PRODUCT.PRODUCT_ID%TYPE;
name PRODUCT.PRODUCT%TYPE;
price PRODUCT.AMOUNT%TYPE;
qty_remaining PRODUCT.QUANTITY_REMAINING%TYPE;
cat_id product.category_id%TYPE;
merchant_id PRODUCT.m_id%TYPE;
rating product.rating%TYPE;
CURSOR C is SELECT * FROM PRODUCT where amount = (select max(amount) from product);
BEGIN
OPEN C;
LOOP
FETCH C INTO p_id,name,price,qty_remaining,cat_id,merchant_id,rating;
EXIT WHEN C%notfound;
 dbms_output.put_line(p_id||' '||name||' '||price||' '||qty_remaining||' '||cat_id||' '||merchant_id||' '||rating);
END LOOP;
CLOSE C;
END;
/
set serveroutput off


--6. Display Rating of all Sellers in descending order using cursor.
set serveroutput on
/
DECLARE
m_id merchant.m_id%TYPE;
NAME merchant.m_name%TYPE;
rating merchant.rating%TYPE;
CURSOR CUR IS SELECT m_id,m_name,rating FROM MERCHANT order by rating desc;
BEGIN
OPEN CUR;
LOOP
FETCH CUR INTO m_id,name,rating;
EXIT WHEN CUR%notfound;
  dbms_output.put_line(name||' '||rating);
END LOOP;
CLOSE CUR;
END;
/
set serveroutput off

--7. Create a trigger to update the remaining quantity of product in the product table, when a new entry in order_products table is inserted.
set serveroutput on
/
CREATE or REPLACE TRIGGER trig AFTER INSERT ON ORDER_PRODUCTS FOR EACH ROW
BEGIN
UPDATE PRODUCT
SET QUANTITY_REMAINING = QUANTITY_REMAINING - :NEW.QUANTITY WHERE
product.product_id = :NEW.PRODUCT_ID;
END;
/
set serveroutput off


--8. Create a trigger to update product rating and seller rating when a new entry in the order_products table is inserted.
insert into order_PRODUCTS values('13O','7P',3,'6S',700,0,4.8);

set serveroutput on
/
CREATE or REPLACE TRIGGER trig AFTER INSERT ON ORDER_PRODUCTS FOR EACH ROW
BEGIN
UPDATE PRODUCT SET RATING = (RATING+:NEW.PRODUCT_RATING)/2 WHERE PRODUCT_ID = :NEW.PRODUCT_ID;
UPDATE MERCHANT SET RATING = (RATING+:NEW.PRODUCT_RATING)/2 WHERE M_ID = :NEW.M_ID;
END;
/
set serveroutput off


--9. Create a trigger to check when a new entry is to be inserted in the order_products table the quantity column satisfies the remaining quantity column from the product table.
set serveroutput on
/
CREATE OR REPLACE TRIGGER TRIG BEFORE INSERT ON ORDER_PRODUCTS FOR EACH ROW
DECLARE
quantity_r PRODUCT.QUANTITY_REMAINING%TYPE;
BEGIN
SELECT QUANTITY_REMAINING INTO quantity_r FROM PRODUCT WHERE PRODUCT.PRODUCT_ID = :NEW.PRODUCT_ID;
IF( quantity_r - :NEW.QUANTITY < 0) THEN
   RAISE_APPLICATION_ERROR( -20001, 'Insufficient products' );
END IF;
END;
/
set serveroutput off