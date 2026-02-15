USE Retail_Store;
SELECT * FROM customers;
SELECT * FROM orders;
SELECT * FROM products;
SELECT * FROM order_items;
SELECT * FROM payments;
SELECT * FROM product_reviews;

                                    #Level 5: Subqueries (Inner Queries) 

-- 1. List all products priced above the average product price

 select * from products where price> (select round(avg(price)) from products);
 
--  2. Find customers who have placed at least one order 

select * from customers where customer_id in (Select customer_id from orders);

-- 3. Show orders whose total amount is above the average for that customer 

select o.customer_id,o.order_id,o.status,o.total_amount 
from orders o
where o.total_amount>
(select avg(total_amount) from orders
where customer_id=o.customer_id);

-- 4. Display customers who haven’t placed any orders 

select * from customers where customer_id not in (select customer_id from orders);

-- 5. Show products that were never ordered 

select * from products where product_id not in (select product_id from order_items);

-- 6. Show highest value order per customer 
select o.customer_id, o.order_id, o.total_amount 
from orders o
where o.total_amount=
(select max(total_amount) from orders 
where customer_id=o.customer_id)
order by o.customer_id asc;

-- 7. Combine data from three tables: customer, order, and payment
select customers.name,customers.customer_id,  max(total_amount) as Highest_order from 
customers inner join orders
on customers.customer_id=orders.customer_id
group by customers.customer_id;

