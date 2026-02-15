
-- Level 6: Set Operations 
-- 1. List all customers who have either placed an order or written a product review -- 
select  * from customers where customer_id in 
(select customer_id from orders
union
select customer_id from product_reviews 
where customer_id is not null
);

-- 2. List all customers who have placed an order as well as reviewed a product [intersect not 
-- supported]

select * from customers where customer_id in
(select customer_id from orders)
and 
customer_id in 
(select customer_id from product_reviews 
where customer_id is not null);