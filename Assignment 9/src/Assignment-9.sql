drop table merchant;
drop table category;
drop table product;
drop table customer;
drop table orders;
drop table order_products;

//again create all the tables and insert values from assign-8

Alter table product
MODIFY rating numeric(2,1) DEFAULT 0.0;

Alter table category
modify quantity_remaining numeric(5,1) DEFAULT 0.0;

update product p set p.rating=(SELECT AVG(product_rating) from order_products GROUP BY product_id HAVING product_id = p.product_id);
update category c set c.quantity_remaining=(select sum(quantity_remaining) from product GROUP BY category_id HAVING category_id=c.category_id);
update merchant m set m.rating = (select AVG(product_rating) from order_products GROUP BY m_id HAVING m_id = m.m_id);
update product p set p.amount=1500 where p.product_id IN (select product_id from order_products group by product_id HAVING COUNT(order_id) = (select MIN(count(order_id)) from order_products group by product_id));
select * from product where product_id IN( select product_id from (select product_id,count(order_id) from order_products group by product_id HAVING count(order_id)=(select MAX(count(order_id)) from order_products group by product_id)));
select * from order_products where product_rating IN (select max(product_rating) from order_products);
select * from product where product_id IN (select product_id from order_products where m_id IN (select m_id from merchant where rating IN (select max(rating) from merchant))) order by amount desc;
select * from merchant where rating>=4 order by rating desc;
select rating, m_name from merchant where m_id IN (select m_id from (select m_id, count(order_id) from order_products group by m_id order by count(order_id)));
select * from category where quantity_remaining IN (select max(quantity_remaining) from category);
select * from product where amount >= 1000;
select * from customer where customer_id IN (select customer_id from(select customer_id, category_id, count(order_id) from (select o.order_id,o.product_id,p.category_id,oi.customer_id from product p, orders oi, order_products o where o.order_id=oi.order_id AND o.product_id=p.product_id) group by customer_id,category_id HAVING count(order_id)<=1));
select * from product where category_id IN (select category_id from category where category='Books') order by product;
select * from merchant where rating >= 3;
select o.date_ from orders o, order_products op where op.discount<50 AND o.order_id=op.order_id;
select customer_id, name from customer where customer_id IN (select customer_id from (select o.customer_id from customer c, orders o, product p, order_products op where o.customer_id=c.customer_id AND p.quantity_remaining>50 AND p.product_id=op.product_id AND o.order_id=op.order_id));
select rating from product where product_id in(select product_id,count(order_id) from order_products group by product_id HAVING count(order_id)=(select MAX(count(order_id)) from order_products,orders where extract(months from orders.date_)=5 and extract(year from orders.date_)=2020 group by product_id));
select * from product where product_id IN (select product_id from order_products where discount=30);